From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tektoncd-cli: fix updateScript behavior
Date: Tue, 09 Dec 2025 10:17:03 +0000
Message-ID: <469251.patch.5d4c91745129@nixpkgs.nixlore.dev>
In-Reply-To: <469251@nixpkgs.nixlore.dev>
References: <469251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469251/commits/5d4c91745129e7e7f4df7b9085d0e14725081a2b
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tries prevents the automatic update script from selecting older
versions based solely on release dates.

This tries suggestion from https://github.com/NixOS/nixpkgs/pull/461118#issuecomment-3527142105
---
 pkgs/by-name/te/tektoncd-cli-pac/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tektoncd-cli-pac/package.nix b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
index 2a0f7ce92d47..2f9d033efe48 100644
--- a/pkgs/by-name/te/tektoncd-cli-pac/package.nix
+++ b/pkgs/by-name/te/tektoncd-cli-pac/package.nix
@@ -42,7 +42,12 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v([0-9.]+)"
+    ];
+  };
 
   meta = {
     homepage = "https://pipelinesascode.com";
