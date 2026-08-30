From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-ranged-response: modernize
Date: Sun, 30 Aug 2026 15:16:52 +0000
Message-ID: <558082.patch.ec6088424bf9@nixpkgs.nixlore.dev>
In-Reply-To: <558082@nixpkgs.nixlore.dev>
References: <558082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558082/commits/ec6088424bf9f71bbbdcba996c2a2394ce98362f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-ranged-response/default.nix               | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-ranged-response/default.nix b/pkgs/development/python-modules/django-ranged-response/default.nix
index 51a98a1212dd..418c49c533a3 100644
--- a/pkgs/development/python-modules/django-ranged-response/default.nix
+++ b/pkgs/development/python-modules/django-ranged-response/default.nix
@@ -6,14 +6,16 @@
   django,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-ranged-response";
   version = "0.2.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "11gr3jpmb5rvg3scv026kjwwkmnxwivgq5ypxadnnc9p58szy7zp";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9x//NSo3MWub6tcX/Hbk3dbJuZxGgM30eDuXVa8c+YU=";
   };
 
   build-system = [ setuptools ];
@@ -23,10 +25,12 @@ buildPythonPackage rec {
 
   dependencies = [ django ];
 
+  pythonImportsCheck = [ "ranged_response" ];
+
   meta = {
     description = "Modified FileResponse that returns `Content-Range` headers with the HTTP response, so browsers (read Safari 9+) that request the file, can stream the response properly";
     homepage = "https://github.com/wearespindle/django-ranged-fileresponse";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mrmebelman ];
   };
-}
+})
