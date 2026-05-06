From: "Roman" <roman@lerchster.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] proton-cli: use versionCheckHook
Date: Wed, 06 May 2026 21:00:59 +0000
Message-ID: <517435.patch.e6dcff466a41@nixpkgs.nixlore.dev>
In-Reply-To: <517435@nixpkgs.nixlore.dev>
References: <517435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517435/commits/e6dcff466a41fcb23d0b6be203fa89b8d3efe094
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-cli/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
index 62982aafd44b..85117bcc12b2 100644
--- a/pkgs/by-name/pr/proton-cli/package.nix
+++ b/pkgs/by-name/pr/proton-cli/package.nix
@@ -8,8 +8,7 @@
   webkitgtk_4_1,
   gtk3,
   nix-update-script,
-  testers,
-  proton-cli,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -62,14 +61,10 @@ buildGoModule (finalAttrs: {
       --zsh  <($out/bin/proton-cli completion zsh)
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = proton-cli;
-      command = "proton-cli --version";
-      version = finalAttrs.version;
-    };
-    updateScript = nix-update-script { };
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Unofficial command-line client for the Proton suite (Mail, Drive, Calendar, Contacts, Pass)";
