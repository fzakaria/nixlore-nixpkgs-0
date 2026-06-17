From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.dlms-cosem: fix version in setup.py
Date: Wed, 17 Jun 2026 20:52:40 +0000
Message-ID: <532778.patch.8ca5e47471b3@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/8ca5e47471b3bf9d1b3973874dd22fa09dda6c4f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dlms-cosem/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/dlms-cosem/default.nix b/pkgs/development/python-modules/dlms-cosem/default.nix
index 43a2da0ef092..1f7e5bee54bb 100644
--- a/pkgs/development/python-modules/dlms-cosem/default.nix
+++ b/pkgs/development/python-modules/dlms-cosem/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-ZsF+GUVG9bZNZE5daROQJIZZgqpjAkB/bFyre2oGu+E=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'VERSION = "24.1.0"' 'VERSION = "${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
