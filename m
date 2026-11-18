From: "rnhmjoj" <rnhmjoj@eurofusion.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreswan: add patch for CVE-2026-110339
Date: Wed, 18 Nov 2026 07:12:13 +0000
Message-ID: <589782.patch.058a663c792d@nixpkgs.nixlore.dev>
In-Reply-To: <589782@nixpkgs.nixlore.dev>
References: <589782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589782/commits/058a663c792d119fb668b53d900080faefc57802
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Master is not vulnerable.
---
 pkgs/by-name/li/libreswan/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libreswan/package.nix b/pkgs/by-name/li/libreswan/package.nix
index c37c3c58b74e..a400342e2a5a 100644
--- a/pkgs/by-name/li/libreswan/package.nix
+++ b/pkgs/by-name/li/libreswan/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   nixosTests,
   pkg-config,
   systemd,
@@ -58,6 +59,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-v1q7QgIbXBvnqgUyMWOTyY2xeUGg9dr78DDGNxLdCvg=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://libreswan.org/security/CVE-2026-110339/CVE-2026-110339.patch";
+      hash = "sha256-6j9KOMKg6wQ2UMDP7cq5t/crnAbPMTQmGkMUXFolZKk=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
