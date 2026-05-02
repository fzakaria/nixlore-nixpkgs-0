From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pages-cli: fix update script, use `__structuredAttrs`
Date: Sat, 02 May 2026 21:22:25 +0000
Message-ID: <515968.patch.f97b9a3b688f@nixpkgs.nixlore.dev>
In-Reply-To: <515968@nixpkgs.nixlore.dev>
References: <515968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515968/commits/f97b9a3b688f4701ee3d1c5cda1958a48c90298c
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r-ryantm tries to update to the new `latest` tag in it's [runs](https://nixpkgs-update-logs.nix-community.org/git-pages-cli/2026-05-02.log)
---
 pkgs/by-name/gi/git-pages-cli/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-pages-cli/package.nix b/pkgs/by-name/gi/git-pages-cli/package.nix
index 265d6b4451da..1cffae016364 100644
--- a/pkgs/by-name/gi/git-pages-cli/package.nix
+++ b/pkgs/by-name/gi/git-pages-cli/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "git-pages-cli";
   version = "1.8.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromCodeberg {
     owner = "git-pages";
     repo = "git-pages-cli";
@@ -28,7 +30,12 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v(.*)"
+    ];
+  };
 
   meta = {
     description = "Command-line application for uploading a site to a git-pages server";
