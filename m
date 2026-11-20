From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codediff-watcher: init at 0.28.1
Date: Fri, 20 Nov 2026 09:38:10 +0000
Message-ID: <590782.patch.cc399997d71c@nixpkgs.nixlore.dev>
In-Reply-To: <590782@nixpkgs.nixlore.dev>
References: <590782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590782/commits/cc399997d71c12c71f79462203e3f20454108c36
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codediff-watcher/package.nix | 40 ++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/co/codediff-watcher/package.nix

diff --git a/pkgs/by-name/co/codediff-watcher/package.nix b/pkgs/by-name/co/codediff-watcher/package.nix
new file mode 100644
index 000000000000..6bb2342d5298
--- /dev/null
+++ b/pkgs/by-name/co/codediff-watcher/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "codediff-watcher";
+  version = "0.28.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "esmuellert";
+    repo = "codediff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kI/dGVlKc0XcAViCP8kzuqE90YEaKZ1eJsncV0esEtw=";
+  };
+
+  cargoHash = "sha256-gQKJPoZdV9XtFHbove8NXZEGdwaJQDVeZfrgtYd2iIA=";
+
+  buildAndTestSubdir = "crates/watcher";
+
+  nativeCheckInputs = [ git ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native repository watcher for codediff.nvim";
+    homepage = "https://github.com/esmuellert/codediff";
+    license = lib.licenses.mit;
+    mainProgram = "codediff-watcher";
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+})
