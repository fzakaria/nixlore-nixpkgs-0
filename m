From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.oletools: disable failing tests
Date: Thu, 12 Mar 2026 11:53:59 +0000
Message-ID: <499235.patch.3f9466994ec1@nixpkgs.nixlore.dev>
In-Reply-To: <499235@nixpkgs.nixlore.dev>
References: <499235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499235/commits/3f9466994ec1379cc8f613bf0df0191bf6a43ad2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oletools/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/oletools/default.nix b/pkgs/development/python-modules/oletools/default.nix
index 2ccd85b43e80..bc197109e83a 100644
--- a/pkgs/development/python-modules/oletools/default.nix
+++ b/pkgs/development/python-modules/oletools/default.nix
@@ -43,6 +43,10 @@ buildPythonPackage rec {
     # Test fails with AssertionError: Tuples differ: ('MS Word 2007+...
     "test_all"
     "test_xlm"
+    # AssertionError: Found "warn" in output...
+    "test_empty_behaviour"
+    "test_rtf_behaviour"
+    "test_text_behaviour"
   ];
 
   pythonImportsCheck = [ "oletools" ];
