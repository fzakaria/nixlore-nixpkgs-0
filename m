From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.approvaltests: fix version in version.py
Date: Wed, 17 Jun 2026 20:51:22 +0000
Message-ID: <532778.patch.0ab3722264ad@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/0ab3722264ad3efa8632dbac103a2b97a64d6b99
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/approvaltests/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/approvaltests/default.nix b/pkgs/development/python-modules/approvaltests/default.nix
index 5c91f2217155..60ba742323c7 100644
--- a/pkgs/development/python-modules/approvaltests/default.nix
+++ b/pkgs/development/python-modules/approvaltests/default.nix
@@ -33,6 +33,8 @@ buildPythonPackage rec {
   postPatch = ''
     test -f setup.py || mv setup/setup.approvaltests.py setup.py
 
+    python3 setup/set_version.py '${version}'
+
     patchShebangs internal_documentation/scripts
   '';
 
