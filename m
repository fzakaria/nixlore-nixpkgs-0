From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-overseerr: disable failing test
Date: Sun, 25 Oct 2026 09:49:33 +0000
Message-ID: <578723.patch.801614e1cc84@nixpkgs.nixlore.dev>
In-Reply-To: <578723@nixpkgs.nixlore.dev>
References: <578723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578723/commits/801614e1cc8413d69bccd92315d07eb2df8f892c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-overseerr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-overseerr/default.nix b/pkgs/development/python-modules/python-overseerr/default.nix
index d5c7e443f463..8e602deb7f53 100644
--- a/pkgs/development/python-modules/python-overseerr/default.nix
+++ b/pkgs/development/python-modules/python-overseerr/default.nix
@@ -48,6 +48,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "python_overseerr" ];
 
+  disabledTests = [
+    # Test requires network access to the Overseerr API
+    "test_search_with_encoded_spaces"
+  ];
+
   meta = {
     description = "Client for Overseerr";
     homepage = "https://github.com/joostlek/python-overseerr";
