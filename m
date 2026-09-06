From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-dumper: 1.0.8 -> 1.0.9
Date: Sun, 06 Sep 2026 19:05:56 +0000
Message-ID: <560648.patch.c4b2e3644217@nixpkgs.nixlore.dev>
In-Reply-To: <560648@nixpkgs.nixlore.dev>
References: <560648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560648/commits/c4b2e36442172ebfe36d7f778164916a8ba7571b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-dumper/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
index 42c2ec62002a..b360cfb9e80d 100644
--- a/pkgs/by-name/gi/git-dumper/package.nix
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -6,14 +6,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "git-dumper";
-  version = "1.0.8";
+  version = "1.0.9";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "arthaud";
     repo = "git-dumper";
     tag = finalAttrs.version;
-    hash = "sha256-XU+6Od+mC8AV+w7sd8JaMB2Lc81ekeDLDiGGNu6bU0A=";
+    hash = "sha256-VFWYoXCZ+ec5StKW0cZ6Jj2zcxdeneyvjUB2L8Iy/Q4=";
   };
 
   build-system = [
@@ -28,14 +29,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     requests-pkcs12
   ];
 
-  pythonImportsCheck = [
-    "git_dumper"
-  ];
+  pythonImportsCheck = [ "git_dumper" ];
+
+  # No python tests nor version flag
+  doCheck = false;
 
   meta = {
     description = "Tool to dump a git repository from a website";
     homepage = "https://github.com/arthaud/git-dumper";
-    changelog = "https://github.com/arthaud/git-dumper/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/arthaud/git-dumper/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yechielw ];
     mainProgram = "git-dumper";
