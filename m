From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.grequests: modernize
Date: Fri, 31 Jul 2026 13:56:00 +0000
Message-ID: <547764.patch.b5e5c4d8b3ed@nixpkgs.nixlore.dev>
In-Reply-To: <547764@nixpkgs.nixlore.dev>
References: <547764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547764/commits/b5e5c4d8b3eddb51d5ac56cab6363b5fa72e1d5c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grequests/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/grequests/default.nix b/pkgs/development/python-modules/grequests/default.nix
index 74a2703e9820..dbe51a167420 100644
--- a/pkgs/development/python-modules/grequests/default.nix
+++ b/pkgs/development/python-modules/grequests/default.nix
@@ -7,13 +7,16 @@
   gevent,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "grequests";
   version = "0.7.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    pname = "grequests";
+    inherit (finalAttrs) version;
     hash = "sha256-XDPxQmjfW4+hEH2FN4Fb5v67rW7FYFJNakBLd3jPa6Y=";
   };
 
@@ -27,10 +30,12 @@ buildPythonPackage rec {
     gevent
   ];
 
+  pythonImportsCheck = [ "grequests" ];
+
   meta = {
     description = "Asynchronous HTTP requests";
     homepage = "https://github.com/kennethreitz/grequests";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ matejc ];
   };
-}
+})
