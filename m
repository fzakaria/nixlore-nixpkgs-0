From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] octodns-providers.transip: fix build
Date: Tue, 31 Mar 2026 02:32:09 +0000
Message-ID: <505165.patch.f9f2dfb7e19c@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/f9f2dfb7e19cb2145dbb27bea75b2f42bafe2868
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns-transip/pull/71
---
 .../oc/octodns/providers/transip/package.nix     | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/oc/octodns/providers/transip/package.nix b/pkgs/by-name/oc/octodns/providers/transip/package.nix
index cda582e8397a..a23514a86fcf 100644
--- a/pkgs/by-name/oc/octodns/providers/transip/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/transip/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   octodns,
   pytestCheckHook,
   setuptools,
@@ -19,6 +20,15 @@ buildPythonPackage rec {
     hash = "sha256-O9KhHjCdRt5lejwEqpv0OCwIXaqWVc2/u4ghzbYMiBA=";
   };
 
+  patches = [
+    # Update hex comparison to be case insensitive in tests
+    (fetchpatch {
+      name = "octodns-transip-pull-71.patch";
+      url = "https://github.com/octodns/octodns-transip/commit/100fe61c5ff20a8fce319a48bfc7bbfddc995a48.patch";
+      hash = "sha256-RfLAZSDVjLKUw/2g25vSySGrJdlb0I+HfBZE6hLtc6Q=";
+    })
+  ];
+
   build-system = [
     setuptools
   ];
@@ -38,6 +48,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    # Ignore octoDNS 2.0 deprecation warnings
+    "-W"
+    "ignore::DeprecationWarning"
+  ];
+
   meta = {
     description = "octoDNS provider that targets Transip DNS";
     homepage = "https://github.com/octodns/octodns-transip";
