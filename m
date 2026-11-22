From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.karton-yaramatcher: add patch for karton-core
Date: Sun, 22 Nov 2026 09:35:08 +0000
Message-ID: <591666.patch.512adf1a1557@nixpkgs.nixlore.dev>
In-Reply-To: <591666@nixpkgs.nixlore.dev>
References: <591666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591666/commits/512adf1a15578e507ae310755b151119f44f029e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/karton-yaramatcher/default.nix   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/karton-yaramatcher/default.nix b/pkgs/development/python-modules/karton-yaramatcher/default.nix
index 1bf5b2db8609..7c5b3ef5e61e 100644
--- a/pkgs/development/python-modules/karton-yaramatcher/default.nix
+++ b/pkgs/development/python-modules/karton-yaramatcher/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   karton-core,
   unittestCheckHook,
   yara-python,
@@ -19,6 +20,18 @@ buildPythonPackage rec {
     hash = "sha256-URGW8FyJZ3ktrwolls5ElSWn8FD6vWCA+Eu0aGtPh6U=";
   };
 
+  patches = [
+    # Modernize to karton v6.1.0
+    (fetchpatch2 {
+      name = "modernize.patch";
+      url = "https://github.com/CERT-Polska/karton-yaramatcher/commit/b56f8382f119ee94fdff9e7fbb63e2f5e685c801.patch";
+      hash = "sha256-NMVYMMWa/YTqRsq4KZbsJzuIMW41F1O3EaeEaAqd2c0=";
+      includes = [ "karton/yaramatcher/yaramatcher.py" ];
+    })
+  ];
+
+  pythonRelaxDeps = [ "karton-core" ];
+
   propagatedBuildInputs = [
     karton-core
     yara-python
