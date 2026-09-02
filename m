From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] imgp: modernize
Date: Wed, 02 Sep 2026 23:14:49 +0000
Message-ID: <559318.patch.d47339722311@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/d47339722311217142196f645b9e44ca8df75471
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgp/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/im/imgp/package.nix b/pkgs/by-name/im/imgp/package.nix
index 6a8e50010a5e..5bccbb99f43b 100644
--- a/pkgs/by-name/im/imgp/package.nix
+++ b/pkgs/by-name/im/imgp/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  installShellFiles,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -12,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "imgp";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CmpF4vIu7tXSnMTl/cBq/L4SHinT/ytO2OUjdjrFQRU=";
   };
 
@@ -20,19 +22,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = [ python3Packages.pillow ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   installFlags = [
     "DESTDIR=$(out)"
     "PREFIX="
   ];
 
   postInstall = ''
-    install -Dm555 auto-completion/bash/imgp-completion.bash $out/share/bash-completion/completions/imgp.bash
-    install -Dm555 auto-completion/fish/imgp.fish -t $out/share/fish/vendor_completions.d
-    install -Dm555 auto-completion/zsh/_imgp -t $out/share/zsh/site-functions
-  '';
-
-  checkPhase = ''
-    $out/bin/imgp --help
+    installManPage imgp.1
+    installShellCompletion --cmd imgp \
+      --bash auto-completion/bash/imgp-completion.bash \
+      --fish auto-completion/fish/imgp.fish \
+      --zsh auto-completion/zsh/_imgp
   '';
 
   meta = {
