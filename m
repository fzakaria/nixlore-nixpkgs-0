From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] octodns-providers.bind: fix build
Date: Tue, 31 Mar 2026 02:32:05 +0000
Message-ID: <505165.patch.53a06c036a26@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/53a06c036a26a6f84cc828e367ce56c2ae8e6e60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns-bind/pull/108
---
 pkgs/by-name/oc/octodns/providers/bind/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octodns/providers/bind/package.nix b/pkgs/by-name/oc/octodns/providers/bind/package.nix
index cebea9984ade..fe4dc2da06a4 100644
--- a/pkgs/by-name/oc/octodns/providers/bind/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/bind/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
   buildPythonPackage,
+  dnspython,
   fetchFromGitHub,
+  fetchpatch,
   octodns,
   pytestCheckHook,
-  dnspython,
   setuptools,
 }:
 
@@ -20,6 +21,15 @@ buildPythonPackage rec {
     hash = "sha256-pqcG39iHXjlL5U2InSkg0J7nhQ0TUK8+aYh6UKddSGU=";
   };
 
+  patches = [
+    # Fix SRV record validation test
+    (fetchpatch {
+      name = "octodns-bind-pull-108.patch";
+      url = "https://github.com/octodns/octodns-bind/commit/9393bc013d6bfaa1258f34e484f09f5c6306d477.patch";
+      hash = "sha256-BHKS5kci265xvoaMZ0fN7bir2I9mpS15muq4fWg7ruk=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
