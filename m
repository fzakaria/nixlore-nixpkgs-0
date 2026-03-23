From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certbot: 5.3.1 -> 5.4.0
Date: Mon, 23 Mar 2026 17:28:18 +0000
Message-ID: <502735.patch.13c6e6a191cd@nixpkgs.nixlore.dev>
In-Reply-To: <502735@nixpkgs.nixlore.dev>
References: <502735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502735/commits/13c6e6a191cd4b9c9ea873616cd6e9db471b0ea4
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certbot/default.nix            | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index 3d1500ab1c0f..b7d31f76d771 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -5,7 +5,6 @@
   python,
   runCommand,
   fetchFromGitHub,
-  fetchpatch,
   configargparse,
   acme,
   configobj,
@@ -25,25 +24,17 @@
 
 buildPythonPackage rec {
   pname = "certbot";
-  version = "5.3.1";
+  version = "5.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "certbot";
     tag = "v${version}";
-    hash = "sha256-u9qzZFhvIapXQwxehvMieCV+4uigteSOeHVw7ycMCEU=";
+    hash = "sha256-Tu46Wybod89TiwsVccNuQcweWoeQE1wbH+pDWNC9+kE=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-test_rollback_too_many.patch";
-      url = "https://github.com/certbot/certbot/commit/4c61a450d4a843c66baab6d5d9a42ce0554e99d7.patch";
-      hash = "sha256-PSh2JXoEWNUrqxNh8X5QchyIP8KRHT60T/cLax6VRWo=";
-    })
-  ];
-
-  postPatch = "cd certbot"; # using sourceRoot would interfere with patches
+  sourceRoot = "${src.name}/certbot";
 
   build-system = [ setuptools ];
 
