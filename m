From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cryptography: Fix installing stray files into site-packages
Date: Sat, 25 Apr 2026 20:28:48 +0000
Message-ID: <513457.patch.f197985c255b@nixpkgs.nixlore.dev>
In-Reply-To: <513457@nixpkgs.nixlore.dev>
References: <513457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513457/commits/f197985c255b2d8136846e56fa4140e17fc8cff0
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/python-modules/cryptography/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index d5f2eb5d2711..e3854750ee4d 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -9,6 +9,7 @@
   cffi,
   cryptography-vectors ? (callPackage ./vectors.nix { }),
   fetchFromGitHub,
+  fetchpatch,
   isPyPy,
   libiconv,
   openssl,
@@ -31,6 +32,14 @@ buildPythonPackage rec {
     hash = "sha256-b6wQnPEf18ViqQVch+Jg1w0Cn372QKxLknD9rL4JjxY=";
   };
 
+  # Fix installing stray files into site-packages
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/pyca/cryptography/commit/43eb178ee3aae8d0060221118437b03c23570a41.patch";
+      hash = "sha256-dJkdt28Q0BrM2hNLcOD9f+RWTLelrZTPrm1NZG0HzN0=";
+    })
+  ];
+
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     hash = "sha256-5ElDEl7MdcQfu/hy+POSBcvkNCFAMo6La5s6uRhZ/fM=";
