From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] core: init at 0-unstable-2026-10-16
Date: Tue, 05 Aug 2025 11:09:42 +0000
Message-ID: <431137.patch.cfdc0b60f10c@nixpkgs.nixlore.dev>
In-Reply-To: <431137@nixpkgs.nixlore.dev>
References: <431137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431137/commits/cfdc0b60f10c483ba9b055a42e457988f43ae805
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/core/package.nix | 49 ++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/co/core/package.nix

diff --git a/pkgs/by-name/co/core/package.nix b/pkgs/by-name/co/core/package.nix
new file mode 100644
index 000000000000..ff8d01895878
--- /dev/null
+++ b/pkgs/by-name/co/core/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "core";
+  version = "0-unstable-2026-10-16";
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "core-lang";
+    repo = "core";
+    rev = "2a59f228929191ed4a848a8de03dadbca45c85cb";
+    hash = "sha256-oPsE5dsKQmi8dm5GLQo9pouI0ZoziB6NBlBh4xkbhhQ=";
+  };
+
+  cargoHash = "sha256-3uxefbJA6IlRK8p28iR8jFSc/MVbyscywgmDINRmJio=";
+
+  # Static library is only useful with the disabled `aot` feature
+  postInstall = ''
+    rm -r "$out/lib"
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Compiler, runtime and standard library of Core";
+    longDescription = ''
+      Core is a modern programming language that uses a minimal set of
+      orthogonal building blocks to ensure simplicity, readability,
+      modifiability and stability.
+    '';
+    homepage = "https://core-lang.dev";
+    changelog = "https://core-lang.dev/changes.html";
+    license = with lib.licenses; [
+      eupl12
+      mit
+    ];
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "core";
+    # Arm64 backend and macOS support do not compile
+    # https://codeberg.org/core-lang/core/issues/111
+    platforms = [ "x86_64-linux" ];
+  };
+}
