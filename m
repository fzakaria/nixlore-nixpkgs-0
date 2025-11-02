From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python313Packages.elastic-transport: cherry-pick fix for pytest-asyncio 1.2.0 compatibility
Date: Sun, 02 Nov 2025 20:06:47 +0000
Message-ID: <457894.patch.a5018da1e614@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/a5018da1e614e65a254a80cca43f913a245d7015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/elastic-transport/default.nix         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/elastic-transport/default.nix b/pkgs/development/python-modules/elastic-transport/default.nix
index fe29e2841651..f083603fd0c7 100644
--- a/pkgs/development/python-modules/elastic-transport/default.nix
+++ b/pkgs/development/python-modules/elastic-transport/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   certifi,
   fetchFromGitHub,
+  fetchpatch,
   mock,
   opentelemetry-api,
   opentelemetry-sdk,
@@ -34,6 +35,14 @@ buildPythonPackage rec {
     hash = "sha256-LWSvE88wEwMxRi6IZsMkIRP8UTRfImC9QZnuka1oiso=";
   };
 
+  # FIXME: backport fix for pytest-asyncio 1.2.0, as updating this entire ecosystem is painful
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/elastic/elastic-transport-python/commit/d749d0be54821e81979888ff34b1451354548863.patch";
+      hash = "sha256-FrabqeLn3Sr1sg/lWWYsMPd0CZS/6BZYLnaK66T93BQ=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
