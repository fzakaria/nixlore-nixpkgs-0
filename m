From: "Andreas Wiese" <aw-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.granian: refresh tests' TLS certs
Date: Wed, 17 Dec 2025 18:31:26 +0000
Message-ID: <471742.patch.2f10fd8bad00@nixpkgs.nixlore.dev>
In-Reply-To: <471742@nixpkgs.nixlore.dev>
References: <471742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471742/commits/2f10fd8bad0051445494f9df60d3f65229d9aff7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

granian up to 2.6.0 delivers TLS certificates in its test fixtures which
expired on Dec 1.  This makes those tests fail.  That's somehow good and
bad simultaneously, but anyways unfortunate.

This is fixed upstream, but not in a release.  Fetch and apply the
appropriate patch manually.

(cherry picked from commit 24a82994c40a7dd4889f256e7d0f6f2defa1272f)
---
 pkgs/development/python-modules/granian/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 5bbceb734299..a2de19c8e269 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchurl,
   fetchFromGitHub,
   rustPlatform,
   cacert,
@@ -34,6 +35,11 @@ buildPythonPackage rec {
   # and allow the final application to make the allocator decision
   # via LD_PRELOAD or similar.
   patches = [
+    (fetchurl {
+      # Refresh expired TLS certificates for tests
+      url = "https://github.com/emmett-framework/granian/commit/189f1bed2effb4a8a9cba07b2c5004e599a6a890.patch";
+      hash = "sha256-7FgVR7/lAh2P5ptGx6jlFzWuk24RY7wieN+aLaAEY+c=";
+    })
     ./no-alloc.patch
   ];
 
