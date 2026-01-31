From: "Valentin Lobstein" <balgogan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpprobe: 0.8.0 -> 0.10.12
Date: Sat, 31 Jan 2026 10:29:06 +0000
Message-ID: <485590.patch.3406be4938f1@nixpkgs.nixlore.dev>
In-Reply-To: <485590@nixpkgs.nixlore.dev>
References: <485590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485590/commits/3406be4938f15c2f130e46c5a2997a9ffb4655c3
X-GitHub-Login: Chocapikk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Chocapikk/wpprobe/releases/tag/v0.10.12

- Fix ldflags path: internal/utils.Version -> internal/version.Version
- Skip network-dependent tests

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/by-name/wp/wpprobe/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wp/wpprobe/package.nix b/pkgs/by-name/wp/wpprobe/package.nix
index 63c62506bdf3..defc1635c6d4 100644
--- a/pkgs/by-name/wp/wpprobe/package.nix
+++ b/pkgs/by-name/wp/wpprobe/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wpprobe";
-  version = "0.8.0";
+  version = "0.10.12";
 
   src = fetchFromGitHub {
     owner = "Chocapikk";
     repo = "wpprobe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cu0Bs9oDD/OAKASLXsLPve0e92PoHUaLmk6C+VDIaCU=";
+    hash = "sha256-fIPgWHPAjMQcKvH8fJhQUx08JfUfhOZAHSQCZ4YKK3k=";
   };
 
   vendorHash = "sha256-pAKFrdja+rH0kiJH6hToZwLjE8lLBHFAUCjnCLbgxVo=";
@@ -27,14 +27,14 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/Chocapikk/wpprobe/internal/utils.Version=v${finalAttrs.version}"
+    "-X=github.com/Chocapikk/wpprobe/internal/version.Version=v${finalAttrs.version}"
   ];
 
   doInstallCheck = true;
 
   checkFlags = [
-    # Test requires network access
-    "-skip=TestUpdateWordfence"
+    # Tests require network access
+    "-skip=TestUpdateWordfence|TestAPI_Scan|TestAPI_ScanWithContext|TestAPI_ScanWithProgress|TestAPI_UpdateDatabases"
   ];
 
   meta = {
