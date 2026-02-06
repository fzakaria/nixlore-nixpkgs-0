From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCrate: make overridable
Date: Fri, 06 Feb 2026 20:50:11 +0000
Message-ID: <487749.patch.45946c0b4ec4@nixpkgs.nixlore.dev>
In-Reply-To: <487749@nixpkgs.nixlore.dev>
References: <487749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487749/commits/45946c0b4ec407ddbd76bfaf42138e9311925d69
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows overriding input attributes.

This should make overriding Rust derivations a little easier.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/rust/fetchcrate.nix | 57 +++++++++++++-------------
 1 file changed, 29 insertions(+), 28 deletions(-)

diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
index cd708f6a078c..600fd6d6bcd1 100644
--- a/pkgs/build-support/rust/fetchcrate.nix
+++ b/pkgs/build-support/rust/fetchcrate.nix
@@ -3,35 +3,36 @@
   fetchzip,
   fetchurl,
 }:
+lib.makeOverridable (
+  {
+    crateName ? args.pname,
+    pname ? null,
+    # The `dl` field of the registry's index configuration
+    # https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
+    registryDl ? "https://static.crates.io/crates",
+    version,
+    unpack ? true,
+    ...
+  }@args:
 
-{
-  crateName ? args.pname,
-  pname ? null,
-  # The `dl` field of the registry's index configuration
-  # https://doc.rust-lang.org/cargo/reference/registry-index.html#index-configuration
-  registryDl ? "https://static.crates.io/crates",
-  version,
-  unpack ? true,
-  ...
-}@args:
-
-assert pname == null || pname == crateName;
+  assert pname == null || pname == crateName;
 
-(if unpack then fetchzip else fetchurl) (
-  {
-    name = "${crateName}-${version}.tar.gz";
-    url = "${registryDl}/${crateName}/${version}/download";
+  (if unpack then fetchzip else fetchurl) (
+    {
+      name = "${crateName}-${version}.tar.gz";
+      url = "${registryDl}/${crateName}/${version}/download";
 
-    passthru = { inherit pname version; };
-  }
-  // lib.optionalAttrs unpack {
-    extension = "tar.gz";
-  }
-  // removeAttrs args [
-    "crateName"
-    "pname"
-    "registryDl"
-    "version"
-    "unpack"
-  ]
+      passthru = { inherit pname version; };
+    }
+    // lib.optionalAttrs unpack {
+      extension = "tar.gz";
+    }
+    // removeAttrs args [
+      "crateName"
+      "pname"
+      "registryDl"
+      "version"
+      "unpack"
+    ]
+  )
 )
