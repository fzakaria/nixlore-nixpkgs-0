From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.word2number: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:02 +0000
Message-ID: <532778.patch.889ea4c0319b@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/889ea4c0319be40c017a48027b201cccb4319501
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/word2number/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/word2number/default.nix b/pkgs/development/python-modules/word2number/default.nix
index 0d5d92686d4d..abafd5a46f77 100644
--- a/pkgs/development/python-modules/word2number/default.nix
+++ b/pkgs/development/python-modules/word2number/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-dgHPEfieNDZnP6+YvywvN3ZzmeICav0WMYKkWDSJ/LE=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version = '1.0'" "version = '${version}'"
+  '';
+
   build-system = [
     setuptools-scm
   ];
