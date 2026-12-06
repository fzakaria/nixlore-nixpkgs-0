From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] openjdk: set CPE
Date: Sun, 06 Dec 2026 17:29:48 +0000
Message-ID: <598381.patch.c068c5d5a552@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/c068c5d5a55289310d5d826b712d5507505b0cdd
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendor seems to be oracle[1]. Also, openjdk_headless doesn't match
anything, hence we hardcode openjdk as product.

Both things fix using bombon + grype identifying vulnerabilities on this
package for me.

We only do so because of uncertainty regarding how CPEs for JDK8 are
supposed to look like[2] and fixing this for all but the very oldest
version is already a massive net-improvement.

[1] https://cpe.gcve.eu/products/8263daec-d494-5223-bb1f-fd54ac9e7e03
[2] https://github.com/NixOS/nixpkgs/pull/594263#discussion_r4732799668
---
 pkgs/development/compilers/openjdk/generic.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 4150e4a08e2a..3193d1df6c83 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -588,5 +588,13 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/NixOS/nixpkgs/issues/281618
     # error: ‘isnanf’ was not declared in this scope
     broken = !atLeast11 && stdenv.hostPlatform.isMusl;
+  }
+  // lib.optionalAttrs atLeast11 {
+    identifiers.cpeParts = {
+      product = "openjdk";
+      vendor = "oracle";
+      inherit version;
+      update = "*";
+    };
   };
 })
