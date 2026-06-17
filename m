From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.ourgroceries: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:43 +0000
Message-ID: <532778.patch.e1b40f53816a@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/e1b40f53816ac5713addbb7f4e1dd1a07414a801
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ourgroceries/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ourgroceries/default.nix b/pkgs/development/python-modules/ourgroceries/default.nix
index 833f6072ae5b..b95a92ed680c 100644
--- a/pkgs/development/python-modules/ourgroceries/default.nix
+++ b/pkgs/development/python-modules/ourgroceries/default.nix
@@ -19,6 +19,11 @@ buildPythonPackage rec {
     hash = "sha256-tlgctQvbR2YzM6Q1A/P1i40LSt4/2hsetlDeO07RBPE=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='1.5.3'" "version='${version}'"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
