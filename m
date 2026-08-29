From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] pre-commit: simplify test repository setup
Date: Sat, 29 Aug 2026 17:01:57 +0000
Message-ID: <557750.patch.99ff9d4036c6@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/99ff9d4036c6f3c9b9e44aac0edaa979e8ca2315
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 97e441851ab6..3725ab86fce6 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -107,7 +107,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     export DOTNET_ROOT="${dotnet-sdk}/share/dotnet"
   ''
   + ''
-    git init -b master
+    # Some CLI tests expect to run in a Git repository.
+    git init
   '';
 
   disabledTests = [
