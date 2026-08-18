From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python3Packages.nats-python: add pkg-resources-backport
Date: Tue, 18 Aug 2026 15:18:14 +0000
Message-ID: <553966.patch.9a28c1baa1e1@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/9a28c1baa1e1ac5be66d5387e6d8789c2687041e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nats-python/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nats-python/default.nix b/pkgs/development/python-modules/nats-python/default.nix
index 8c9342ad17f0..0c1745aa4b39 100644
--- a/pkgs/development/python-modules/nats-python/default.nix
+++ b/pkgs/development/python-modules/nats-python/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  pkg-resources-backport,
   poetry-core,
   setuptools,
 }:
@@ -30,7 +31,10 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependencies = [ setuptools ];
+  dependencies = [
+    pkg-resources-backport
+    setuptools
+  ];
 
   # Tests require a running NATS server
   doCheck = false;
