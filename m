From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dovecot_2_3: mark as insecure
Date: Fri, 20 Nov 2026 23:15:14 +0000
Message-ID: <591062.patch.3c83ea2ec364@nixpkgs.nixlore.dev>
In-Reply-To: <591062@nixpkgs.nixlore.dev>
References: <591062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591062/commits/3c83ea2ec364963ca19aee14ac8cbec78eefdd44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dovecot CE 2.3 is end of life upstream.
No 2.3 release has been made since 2.3.21.1 (2024-08),
while NVD matches 16 CVEs published so far in 2026 to 2.3.21.1
(one of them rated critical).

(cherry picked from commit 2cfd276b6fab6c5b134ead51f8168c0d2fcb948c)
---
 pkgs/by-name/do/dovecot/2.3.nix     | 3 +++
 pkgs/by-name/do/dovecot/generic.nix | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/2.3.nix b/pkgs/by-name/do/dovecot/2.3.nix
index 3b8ad371034e..aed9dcb70dd2 100644
--- a/pkgs/by-name/do/dovecot/2.3.nix
+++ b/pkgs/by-name/do/dovecot/2.3.nix
@@ -1,6 +1,9 @@
 import ./generic.nix {
   version = "2.3.21.1";
   hash = "sha256-1THBB401r6AnZbnHGhIq+o+nR8v94O0mIX68Pv0miiE=";
+  knownVulnerabilities = [
+    "Dovecot CE 2.3 is end of life upstream and has had no release since 2.3.21.1 (2024-08), which is affected by later CVEs. Consider switching to pkgs.dovecot (2.4.x)."
+  ];
   patches = fetchpatch: [
     # Fix loading extended modules.
     ./load-extended-modules.patch
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 7c54332c89ab..3d471ad96663 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -2,6 +2,7 @@
   version,
   hash,
   patches,
+  knownVulnerabilities ? [ ],
 }:
 {
   autoreconfHook,
@@ -249,6 +250,7 @@ stdenv.mkDerivation (finalAttrs: {
       prince213
     ];
     platforms = lib.platforms.unix;
+    inherit knownVulnerabilities;
   };
   passthru = {
     inherit dovecot_pigeonhole;
