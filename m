From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corosync: 3.1.9 -> 3.1.10
Date: Mon, 29 Dec 2025 17:46:35 +0000
Message-ID: <475102.patch.2d471e0cfd61@nixpkgs.nixlore.dev>
In-Reply-To: <475102@nixpkgs.nixlore.dev>
References: <475102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475102/commits/2d471e0cfd61ff1881188863261a3961214b2617
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/corosync/corosync/releases/tag/v3.1.10

The derivation is now built directly from the source repository,
the existing tarballs source was not mentioned in the recent
changelogs.
---
 pkgs/by-name/co/corosync/package.nix | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/co/corosync/package.nix b/pkgs/by-name/co/corosync/package.nix
index a885dd1e5a4f..75f057a357b8 100644
--- a/pkgs/by-name/co/corosync/package.nix
+++ b/pkgs/by-name/co/corosync/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch2,
+  fetchFromGitHub,
+  autoreconfHook,
   makeWrapper,
   pkg-config,
   kronosnet,
@@ -24,24 +24,19 @@
 let
   inherit (lib) optional;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "corosync";
-  version = "3.1.9";
+  version = "3.1.10";
 
-  src = fetchurl {
-    url = "http://build.clusterlabs.org/corosync/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-IDNUu93uGpezxQoHbq6JxjX0Bt1nTMrvyUu5CSrNlTU=";
+  src = fetchFromGitHub {
+    owner = "corosync";
+    repo = "corosync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9x19et+SEH+6Ufwx2MunQxX9wGfZgHCabd1IABTB8rk=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "CVE-2025-30472.patch";
-      url = "https://github.com/corosync/corosync/commit/7839990f9cdf34e55435ed90109e82709032466a.patch??full_index=1";
-      hash = "sha256-EgGTfOM9chjLnb1QWNGp6IQQKQGdetNkztdddXlN/uo=";
-    })
-  ];
-
   nativeBuildInputs = [
+    autoreconfHook
     makeWrapper
     pkg-config
   ];
@@ -112,4 +107,4 @@ stdenv.mkDerivation rec {
       ryantm
     ];
   };
-}
+})
