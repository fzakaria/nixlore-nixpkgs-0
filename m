From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] tzdata: fix tests by running against the release timestamp
Date: Sat, 07 Nov 2026 14:47:47 +0000
Message-ID: <584522.patch.e2837c75aa05@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/e2837c75aa05407bf026547e3419892fb0666313
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A tzdata`

sourced from
<https://github.com/nixos/nixpkgs/pull/582265#issuecomment-6589507902>

Co-authored-by: Sergei Trofimovich <slyich@gmail.com>
(cherry picked from commit e3e93a80b81f03e0ef4092a9b1b5051fdf970286)
---
 pkgs/by-name/tz/tzdata/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index bd2f940b4bce..1da56ba558ad 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -106,6 +106,17 @@ stdenv.mkDerivation (finalAttrs: {
     cp tzfile.h "$dev/include/tzfile.h"
   '';
 
+  preCheck = ''
+    # Releases 2026e and 2026f fail if built on or after 2026-11-01
+    # Mitigate this and potential future issues by testing with the release timestamp
+    # See: https://lists.iana.org/hyperkitty/list/tz@iana.org/message/WCIAEEDCPA5HT3LLJK6YQ6FH7ND5ORIK/
+    release_timestamp=$(awk '/^Release /{print $4, $5, $6; exit}' NEWS)
+    release_time_t=$(date -d"$release_timestamp" +%s)
+    checkFlagsArray+=(
+      "CHECK_NOW_TIMESTAMP=$release_time_t"
+    )
+  '';
+
   setupHook = ./tzdata-setup-hook.sh;
 
   # PostgreSQL is sensitive to tzdata updates, because the test-suite often breaks.
