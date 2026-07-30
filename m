From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pystalk: replace recursive function
Date: Thu, 30 Jul 2026 07:43:12 +0000
Message-ID: <547337.patch.ecf755fc31cb@nixpkgs.nixlore.dev>
In-Reply-To: <547337@nixpkgs.nixlore.dev>
References: <547337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547337/commits/ecf755fc31cbc97955ba2a2865410b9d00e96021
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystalk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystalk/default.nix b/pkgs/development/python-modules/pystalk/default.nix
index 386aaa6cee9b..a3458bf79ec5 100644
--- a/pkgs/development/python-modules/pystalk/default.nix
+++ b/pkgs/development/python-modules/pystalk/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pystalk";
   version = "0.8.1";
   pyproject = true;
@@ -32,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ jbcrail ];
   };
-}
+})
