From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.python-memcached: fix version in memcache.py
Date: Wed, 17 Jun 2026 20:51:30 +0000
Message-ID: <532778.patch.6c3967b67006@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/6c3967b67006ae2e632359aa4241944a5003be0b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-memcached/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-memcached/default.nix b/pkgs/development/python-modules/python-memcached/default.nix
index c3b8e28159b3..e7555b11fad6 100644
--- a/pkgs/development/python-modules/python-memcached/default.nix
+++ b/pkgs/development/python-modules/python-memcached/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-Qko4Qr9WofeklU0uRRrSPrT8YaBYMCy0GP+TF7YZHLI=";
   };
 
+  postPatch = ''
+    substituteInPlace memcache.py \
+      --replace-fail '__version__ = "1.60"' '__version__ = "${version}"'
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   nativeCheckInputs = [
