From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] python3Packages.tzxmq: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 14:03:05 +0000
Message-ID: <564599.patch.f9def495b952@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/f9def495b9520854ee67ffd1a6aece8f7e6050e0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txzmq/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/txzmq/default.nix b/pkgs/development/python-modules/txzmq/default.nix
index 87051dd144df..2789142ee214 100644
--- a/pkgs/development/python-modules/txzmq/default.nix
+++ b/pkgs/development/python-modules/txzmq/default.nix
@@ -8,16 +8,15 @@
   twisted,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "txzmq";
   version = "1.0.0";
   pyproject = true;
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchPypi {
-    inherit version;
+    inherit (finalAttrs) version;
     pname = "txZMQ";
     hash = "sha256-jWB9C/CcqUYAuOQvByHb5D7lOgRwGCNErHrOfljcYXc=";
   };
@@ -39,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.mpl20;
     maintainers = [ ];
   };
-}
+})
