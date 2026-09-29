From: "shard7" <sh7user@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iceoryx2-cli: init at 0.10.0
Date: Tue, 29 Sep 2026 21:09:22 +0000
Message-ID: <568388.patch.805cf81e8214@nixpkgs.nixlore.dev>
In-Reply-To: <568388@nixpkgs.nixlore.dev>
References: <568388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568388/commits/805cf81e82141bf281e73e2a8ead30b01ff7dd9f
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iceoryx2-cli/package.nix | 63 ++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ic/iceoryx2-cli/package.nix

diff --git a/pkgs/by-name/ic/iceoryx2-cli/package.nix b/pkgs/by-name/ic/iceoryx2-cli/package.nix
new file mode 100644
index 000000000000..fceb8a9df606
--- /dev/null
+++ b/pkgs/by-name/ic/iceoryx2-cli/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "iceoryx2-cli";
+  version = "0.10.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "eclipse-iceoryx";
+    repo = "iceoryx2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BTLt6HEQbiOC3NdYKqnlg1XOYFZrH/WZtTDAiM+9uuo=";
+  };
+
+  buildAndTestSubdir = "iceoryx2-cli";
+  cargoHash = "sha256-2CoBxHqefPIalvS9hpny11JbaqMBkOAYMMM/kxhcIlo=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  # Tests mutate PATH and fail when run in parallel
+  dontUseCargoParallelTests = true;
+
+  # `iox2 <command>` only looks for `iox2-<command>` in PATH. Keep the commands of this package in
+  # libexec and put that on PATH, so they are found without being installed into a profile and
+  # are not listed twice when they are
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+    mkdir -p $out/libexec/iceoryx2-cli
+    mv $out/bin/iox2-* $out/libexec/iceoryx2-cli/
+    wrapProgram $out/bin/iox2 \
+      --prefix PATH : $out/libexec/iceoryx2-cli
+  '';
+
+  meta = {
+    description = "CLI tooling for interacting with iceoryx2 systems";
+    longDescription = ''
+      Command-line tools for interacting with systems built on
+      [iceoryx2](https://iceoryx.io), a zero-copy and lock-free inter-process
+      communication middleware.
+    '';
+    homepage = "https://iceoryx.io";
+    maintainers = with lib.maintainers; [ shard7 ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        asl20
+      ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "i686-linux"
+    ]
+    ++ lib.platforms.darwin
+    ++ lib.platforms.windows;
+    mainProgram = "iox2";
+  };
+})
