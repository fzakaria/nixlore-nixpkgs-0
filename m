From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.greek-accentuation: modernize
Date: Mon, 20 Jul 2026 15:16:32 +0000
Message-ID: <543888.patch.25eedba60858@nixpkgs.nixlore.dev>
In-Reply-To: <543888@nixpkgs.nixlore.dev>
References: <543888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543888/commits/25eedba60858f8563d0f2a273e515bda41d39d6c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/greek-accentuation/default.nix   | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/greek-accentuation/default.nix b/pkgs/development/python-modules/greek-accentuation/default.nix
index 82211721621c..fb7838425bff 100644
--- a/pkgs/development/python-modules/greek-accentuation/default.nix
+++ b/pkgs/development/python-modules/greek-accentuation/default.nix
@@ -4,20 +4,27 @@
   fetchPypi,
   setuptools,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "greek-accentuation";
   version = "1.2.0";
   pyproject = true;
+
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    pname = "greek-accentuation";
+    inherit (finalAttrs) version;
     hash = "sha256-l2HZXdqlLubvy2bWhhZVYGMpF0DXVKTDFehkcGF5xdk=";
   };
 
   build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "greek_accentuation" ];
+
   meta = {
     description = "Python 3 library for accenting (and analyzing the accentuation of) Ancient Greek words";
     homepage = "https://github.com/jtauber/greek-accentuation";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kmein ];
   };
-}
+})
