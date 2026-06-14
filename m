From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.stravaweblib: migrate to pyproject
Date: Sun, 14 Jun 2026 00:12:15 +0000
Message-ID: <531500.patch.0d041b8c24af@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/0d041b8c24af31d4d1b92c3256e20aa960de051a
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stravaweblib/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
index e32ce1c02d4e..d25f636741eb 100644
--- a/pkgs/development/python-modules/stravaweblib/default.nix
+++ b/pkgs/development/python-modules/stravaweblib/default.nix
@@ -16,7 +16,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "stravaweblib";
   version = "0.0.10";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -37,6 +37,10 @@ buildPythonPackage (finalAttrs: {
     beautifulsoup4
   ];
 
+  pythonRelaxDeps = [
+    "stravalib"
+  ];
+
   pythonImportsCheck = [ "stravaweblib" ];
 
   passthru.updateScript = nix-update-script { };
