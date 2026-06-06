From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inspircd: apply patches for missing escaping in LDAP modules
Date: Sat, 06 Jun 2026 15:50:10 +0000
Message-ID: <528856.patch.d165db786cbe@nixpkgs.nixlore.dev>
In-Reply-To: <528856@nixpkgs.nixlore.dev>
References: <528856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528856/commits/d165db786cbeece21655bb1f17eb696c1ef63794
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to bypass auth or gain privileges for certain
configurations.
https://docs.inspircd.org/security/2026-01/
---
 pkgs/by-name/in/inspircd/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/in/inspircd/package.nix b/pkgs/by-name/in/inspircd/package.nix
index 1980e8707107..7e0807931cf2 100644
--- a/pkgs/by-name/in/inspircd/package.nix
+++ b/pkgs/by-name/in/inspircd/package.nix
@@ -67,6 +67,7 @@ in
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   nixosTests,
   perl,
   pkg-config,
@@ -157,6 +158,22 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-fMfsNbkp9M8KiuhwOEFmPjowZ4JLP4IpX6LRO9aLHzY=";
   };
 
+  patches = [
+    # Additions to LDAP code for the benefit of the next patch
+    (fetchpatch {
+      name = "inspircd-ldap-api.patch";
+      url = "https://github.com/inspircd/inspircd/commit/b7e5357b144c2e20c72431e22f0f2b13e5be82ce.patch";
+      hash = "sha256-nrgjmSBEIXdhlu/3WbMspIgSTHR29D4TfvKZ26JcYHs=";
+    })
+    # Resolves missing escaping in LDAP search filters which can be used to bypass auth
+    # https://docs.inspircd.org/security/2026-01/
+    (fetchpatch {
+      name = "inspircd-ldap-filter-escape.patch";
+      url = "https://github.com/inspircd/inspircd/commit/6319ae4fb8c10dabc9464ad49faec532096fbcb5.patch";
+      hash = "sha256-RtwNZA3PZDtQ5wW0TfCrvD+zfQHTFLg4mQRP5/qrAzg=";
+    })
+  ];
+
   outputs = [
     "bin"
     "lib"
