From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dash: 0.5.12 -> 0.5.13
Date: Tue, 07 Oct 2025 03:20:27 +0000
Message-ID: <449338.patch.42ed6a1de687@nixpkgs.nixlore.dev>
In-Reply-To: <449338@nixpkgs.nixlore.dev>
References: <449338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449338/commits/42ed6a1de687196bb776c55aec61304f936ab03d
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the dash shell to 0.5.13 and fetches patches for two
regressions introduced in that version.
---
 pkgs/by-name/da/dash/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dash/package.nix b/pkgs/by-name/da/dash/package.nix
index 6c21d4edeff1..f6f23c90122c 100644
--- a/pkgs/by-name/da/dash/package.nix
+++ b/pkgs/by-name/da/dash/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   pkg-config,
   fetchurl,
+  fetchpatch,
   libedit,
   runCommand,
   dash,
@@ -11,13 +12,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dash";
-  version = "0.5.12";
+  version = "0.5.13";
 
   src = fetchurl {
     url = "http://gondor.apana.org.au/~herbert/dash/files/dash-${finalAttrs.version}.tar.gz";
-    hash = "sha256-akdKxG6LCzKRbExg32lMggWNMpfYs4W3RQgDDKSo8oo=";
+    hash = "sha256-/Y2hIeMGsn9ZMwYTQXsYK4hE8R4mlTHMRyC/Uj4+Btc=";
   };
 
+  patches = [
+    # Inverted if typo
+    (fetchpatch {
+      url = "https://git.kernel.org/pub/scm/utils/dash/dash.git/patch/?id=6dcc007a72f13c3e518a65bffef571795ad6678c";
+      hash = "sha256-lOL/MaDHk1D/1387Exaa31mVOf3e70zRzluiFGEtUz4=";
+    })
+    # Missing NUL byte due to off-by-one
+    (fetchpatch {
+      url = "https://git.kernel.org/pub/scm/utils/dash/dash.git/patch/?id=85ae9ea3b7a9d5bc4e95d1bacf3446c545b6ed8b";
+      hash = "sha256-crsE64oC/LebzggijMHBnGHSmeAy4LB57LHcL62+zBw=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isStatic [ pkg-config ];
