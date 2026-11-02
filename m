From: "undefined" <i@undefined.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb: fix build with rustc 1.99
Date: Mon, 02 Nov 2026 09:47:23 +0000
Message-ID: <582164.patch.5c4fae129e4b@nixpkgs.nixlore.dev>
In-Reply-To: <582164@nixpkgs.nixlore.dev>
References: <582164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582164/commits/5c4fae129e4b90c1d5aa92fc24b9abb1354e81af
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flux-core enables deny(warnings) via the default strict feature; rustc 1.99
deprecates usize::max_value() in flux-core/src/semantic/sub.rs, turning that
warning into a build error. Disable the default features and build with only
cffi, which is required by the Go bindings.
---
 pkgs/by-name/in/influxdb/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/influxdb/package.nix b/pkgs/by-name/in/influxdb/package.nix
index ebc43fc75966..e7678a7c0628 100644
--- a/pkgs/by-name/in/influxdb/package.nix
+++ b/pkgs/by-name/in/influxdb/package.nix
@@ -27,11 +27,10 @@ let
       ./fix-unsigned-char.patch
     ];
 
-    # Don't fail on missing code documentation and allow dead_code/lifetime/unused_assignments warnings
-    postPatch = ''
-      substituteInPlace flux-core/src/lib.rs \
-        --replace-fail "deny(warnings, missing_docs))]" "deny(warnings), allow(dead_code, mismatched_lifetime_syntaxes, unused_assignments))]"
-    '';
+    # the `strict` feature, which is enabled by default, makes warnings fatal.
+    # this often causes build failures when new compiler versions are released.
+    buildNoDefaultFeatures = true;
+    buildFeatures = [ "cffi" ];
     sourceRoot = "${finalAttrs.src.name}/libflux";
 
     cargoHash = "sha256-A6j/lb47Ob+Po8r1yvqBXDVP0Hf7cNz8WFZqiVUJj+Y=";
