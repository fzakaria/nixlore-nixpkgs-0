From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] josm: add update script
Date: Sat, 19 Jul 2025 16:36:41 +0000
Message-ID: <426705.patch.f58ecd696683@nixpkgs.nixlore.dev>
In-Reply-To: <426705@nixpkgs.nixlore.dev>
References: <426705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426705/commits/f58ecd6966830b14acf4077806141ebaedef986d
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by reverting 7e2e65497cb15c473e8bc07d545a3f5f108ed24a temporarily
and running the script. I got the same diff, and the output was cached,
so I'm pretty sure this works.
---
 pkgs/by-name/jo/josm/package.nix |  5 +++++
 pkgs/by-name/jo/josm/update.sh   | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100755 pkgs/by-name/jo/josm/update.sh

diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index c2558327a456..75ece04ea875 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -63,6 +63,11 @@ stdenv.mkDerivation {
           --prefix _JAVA_OPTIONS : "-Dawt.useSystemAAFontSettings=on"
       '';
 
+  passthru = {
+    inherit srcs;
+    updateScript = ./update.sh;
+  };
+
   meta = {
     description = "Extensible editor for OpenStreetMap";
     homepage = "https://josm.openstreetmap.de/";
diff --git a/pkgs/by-name/jo/josm/update.sh b/pkgs/by-name/jo/josm/update.sh
new file mode 100755
index 000000000000..b41781434c91
--- /dev/null
+++ b/pkgs/by-name/jo/josm/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nurl pup common-updater-scripts
+
+# partially taken from jitsi-meet/update.sh, as they both scrape an apt repo.
+
+set -euo pipefail
+
+version="$(curl https://josm.openstreetmap.de/apt/pool/universe/j/josm/ |
+  pup 'a[href] text{}' |
+  sed -nr 's/josm_[0-9]+.[0-9]+.svn([0-9]+)_all.deb/\1/p' |
+  sort -n |
+  tail -n1)"
+
+pkgHash="$(nurl -H https://github.com/JOSM/josm "$version-tested")"
+
+update-source-version josm "$version" --source-key=srcs.jar
+update-source-version josm "$version" --ignore-same-version --source-key=srcs.macosx
+update-source-version josm "$version" "$pkgHash" --ignore-same-version --source-key=srcs.pkg
