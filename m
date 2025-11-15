From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.sockjs: add patch for async-timeout
Date: Sat, 15 Nov 2025 10:26:47 +0000
Message-ID: <461868.patch.e62fe5dbd7d6@nixpkgs.nixlore.dev>
In-Reply-To: <461868@nixpkgs.nixlore.dev>
References: <461868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461868/commits/e62fe5dbd7d698cfc824b582670f04fa6ef6f075
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sockjs/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/sockjs/default.nix b/pkgs/development/python-modules/sockjs/default.nix
index ceadfea7d037..b12dae9a2879 100644
--- a/pkgs/development/python-modules/sockjs/default.nix
+++ b/pkgs/development/python-modules/sockjs/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   aiohttp,
   setuptools,
 }:
@@ -16,6 +17,15 @@ buildPythonPackage rec {
     hash = "sha256-V+lZoj8gqNVRSdHl2ws7hwcm8rStgWbUG9z0EbNs33Y=";
   };
 
+  patches = [
+    # https://github.com/aio-libs/sockjs/pull/453
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/aio-libs/sockjs/commit/322cec1ddc4ba35d6409565fa170eb03dbaa405b.patch";
+      hash = "sha256-DV+OFiFV/A7ts24xz7pbTYXVvy/NA5kzwayj0m9Kt3I=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ aiohttp ];
