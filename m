From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.devolo-plc-api: 1.5.1 -> 1.6.0
Date: Thu, 15 Oct 2026 09:28:13 +0000
Message-ID: <574371.patch.a14abf696936@nixpkgs.nixlore.dev>
In-Reply-To: <574371@nixpkgs.nixlore.dev>
References: <574371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574371/commits/a14abf6969363f975ac77361151b5f792a65581b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/2Fake/devolo_plc_api/releases/tag/v1.6.0
---
 .../python-modules/devolo-plc-api/default.nix   | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/devolo-plc-api/default.nix b/pkgs/development/python-modules/devolo-plc-api/default.nix
index 0df39e24a88e..670ae2cd1ebf 100644
--- a/pkgs/development/python-modules/devolo-plc-api/default.nix
+++ b/pkgs/development/python-modules/devolo-plc-api/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   httpx,
   protobuf,
   pytest-asyncio_0,
@@ -18,28 +17,16 @@
 
 buildPythonPackage rec {
   pname = "devolo-plc-api";
-  version = "1.5.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "2Fake";
     repo = "devolo_plc_api";
     tag = "v${version}";
-    hash = "sha256-bmZcjvqZwVJzDsdtSbQvJpry2QSSuB6/jOTWG1+jyV4=";
+    hash = "sha256-GOX4rU26ghmrbx6cKomuW/FzjWuTy3lRmrtiwWuktFE=";
   };
 
-  patches = [
-    # Add Python 3.14 support
-    (fetchpatch {
-      url = "https://github.com/2Fake/devolo_plc_api/commit/3b1c167e2df5909910e97bf1626de88b17fb94d1.patch";
-      hash = "sha256-oaLYMvRl2Zcum9XkFQ1Dm1/F/BhURLGKrwh6FguVL9Y=";
-    })
-    (fetchpatch {
-      url = "https://github.com/2Fake/devolo_plc_api/pull/224.patch";
-      hash = "sha256-fDGYhjA/tMFKQnEtix1no8Wf+cp9Ph7keXRq1+sH6YA=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "protobuf>=4.22.0" "protobuf"
