From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tuicr: fix build
Date: Thu, 25 Jun 2026 19:07:45 +0000
Message-ID: <535364.patch.1b9ef0d03063@nixpkgs.nixlore.dev>
In-Reply-To: <535364@nixpkgs.nixlore.dev>
References: <535364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535364/commits/1b9ef0d030636ac190753e751d210e67640fc35b
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: chocoblocko9 <91826251+chocoblocko9@users.noreply.github.com>
---
 pkgs/by-name/tu/tuicr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
index 157b492397fa..7a17df57b567 100644
--- a/pkgs/by-name/tu/tuicr/package.nix
+++ b/pkgs/by-name/tu/tuicr/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuicr";
   version = "0.18.0";
 
+__structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "agavra";
     repo = "tuicr";
@@ -22,9 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   strictDeps = true;
 
-  nativeCheckInputs = [
-    git
-  ];
+  nativeCheckInputs = [ git ];
 
   checkFlags = [
     # expects to be run inside the upstream git repository
