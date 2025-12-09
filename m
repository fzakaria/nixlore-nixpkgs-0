From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aiosql: Make "out" the first derivation
Date: Tue, 09 Dec 2025 11:31:41 +0000
Message-ID: <469261.patch.2a0daa500ba9@nixpkgs.nixlore.dev>
In-Reply-To: <469261@nixpkgs.nixlore.dev>
References: <469261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469261/commits/2a0daa500ba99cafd81caebd0bd2a25ee446c042
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way, "PYTHONPATH=${python3.pkgs.aiosql}/${python3.sitePackages}"
will produce the correct result.
---
 pkgs/development/python-modules/aiosql/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index ea77af58e5da..990d249e4e95 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -20,8 +20,8 @@ buildPythonPackage rec {
   pyproject = true;
 
   outputs = [
-    "doc"
     "out"
+    "doc"
   ];
 
   src = fetchFromGitHub {
