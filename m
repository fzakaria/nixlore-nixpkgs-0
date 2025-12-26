From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgbouncer: 1.24.1 -> 1.25.1
Date: Fri, 26 Dec 2025 09:26:48 +0000
Message-ID: <474285.patch.6ae776a97a71@nixpkgs.nixlore.dev>
In-Reply-To: <474285@nixpkgs.nixlore.dev>
References: <474285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474285/commits/6ae776a97a71570f19307354a75668b7aaf36b41
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-12819.

Changes:
https://www.pgbouncer.org/changelog.html#pgbouncer-125x
---
 pkgs/by-name/pg/pgbouncer/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgbouncer/package.nix b/pkgs/by-name/pg/pgbouncer/package.nix
index 5bab21bf1d99..68bace9c967f 100644
--- a/pkgs/by-name/pg/pgbouncer/package.nix
+++ b/pkgs/by-name/pg/pgbouncer/package.nix
@@ -6,20 +6,26 @@
   libevent,
   c-ares,
   pkg-config,
+  python3,
+  pandoc,
   systemd,
   nixosTests,
 }:
 
 stdenv.mkDerivation rec {
   pname = "pgbouncer";
-  version = "1.24.1";
+  version = "1.25.1";
 
   src = fetchurl {
     url = "https://www.pgbouncer.org/downloads/files/${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-2nKjq6EwcodtBVo+WN1Kukpd5O1hSOcwMxhSRVmP0+A=";
+    hash = "sha256-blZq6S/j739qG54m1gSffXyjnEDinns49tVQCuFdhGU=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    python3
+    pandoc
+  ];
   buildInputs = [
     libevent
     openssl
