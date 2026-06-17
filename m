From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.pymilter: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:21 +0000
Message-ID: <532778.patch.4ec747bd48f9@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/4ec747bd48f934be0f5af60c1482fc50570145cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymilter/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pymilter/default.nix b/pkgs/development/python-modules/pymilter/default.nix
index a54d852e3b83..dda74831930e 100644
--- a/pkgs/development/python-modules/pymilter/default.nix
+++ b/pkgs/development/python-modules/pymilter/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-plaWXwDAIsVzEtrabZuZj7T4WNfz2ntQHgcMCVf5S70=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version = '1.0.5'" "version = '${version}'"
+  '';
+
   build-system = [
     setuptools
   ];
