From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resync-rs: init at v0.3.0
Date: Sun, 24 May 2026 19:44:56 +0000
Message-ID: <523740.patch.73345a8f75c4@nixpkgs.nixlore.dev>
In-Reply-To: <523740@nixpkgs.nixlore.dev>
References: <523740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523740/commits/73345a8f75c484fc25770fd9bbb799524bff04a0
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: PAEPCKE, Michael <git@paepcke.de>
---
 pkgs/by-name/re/resync-rs/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/re/resync-rs/package.nix

diff --git a/pkgs/by-name/re/resync-rs/package.nix b/pkgs/by-name/re/resync-rs/package.nix
new file mode 100644
index 000000000000..1999d4ea1429
--- /dev/null
+++ b/pkgs/by-name/re/resync-rs/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  zstd,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "resync-rs";
+  version = "0.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vedLinuxian";
+    repo = "resync-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ssh2yt9d5QGyhrm03C5txD1WpU2D+hVZBqOsnO5n3PI=";
+  };
+
+  cargoHash = "sha256-rpNDEdzClqIGippLW5bnSVE+VOuT9vwfZ7NGvTMapZY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  meta = {
+    description = "Next-generation parallel delta-sync engine — rsync reimagined in Rust";
+    homepage = "https://github.com/vedLinuxian/resync-rs";
+    changelog = "https://github.com/vedLinuxian/resync-rs/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ paepcke ];
+    mainProgram = "resync";
+  };
+})
