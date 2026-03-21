From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedora-backgrounds: add fedora 39-43 wallpapers, add imagemagick for JXL support
Date: Sat, 21 Mar 2026 20:45:15 +0000
Message-ID: <502027.patch.4b7043ca3d3b@nixpkgs.nixlore.dev>
In-Reply-To: <502027@nixpkgs.nixlore.dev>
References: <502027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502027/commits/4b7043ca3d3bb287d76ced1b6ef1c6e4506d95e6
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/fedora-backgrounds/default.nix | 40 +++++++++++++++++++
 pkgs/data/misc/fedora-backgrounds/generic.nix | 15 ++++---
 2 files changed, 50 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/misc/fedora-backgrounds/default.nix b/pkgs/data/misc/fedora-backgrounds/default.nix
index ca569e3eb16b..54e6d3721db4 100644
--- a/pkgs/data/misc/fedora-backgrounds/default.nix
+++ b/pkgs/data/misc/fedora-backgrounds/default.nix
@@ -69,4 +69,44 @@ in
       hash = "sha256-YSNP7GhS5i5mJDsa4UwsXJm8Tv43r9JxrcYIbkXQKm4=";
     };
   };
+
+  f39 = fedoraBackground rec {
+    version = "39.0.5";
+    src = fetchurl {
+      url = "https://github.com/fedoradesign/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-+dHhLs1X+oe/iLX4A3GlZfjqgZyNfY5f9e1L+Lq1yvo=";
+    };
+  };
+
+  f40 = fedoraBackground rec {
+    version = "40.2.0";
+    src = fetchurl {
+      url = "https://github.com/fedoradesign/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-5CRZV34NJG5K3vZkIsFssot5RXqgcwe9CmHpFofeIFE=";
+    };
+  };
+
+  f41 = fedoraBackground rec {
+    version = "41.0.2";
+    src = fetchurl {
+      url = "https://github.com/fedoradesign/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-CRKy9yqa6BEr8H52YofHN4+1RKm8rq7fln74NkONP1c=";
+    };
+  };
+
+  f42 = fedoraBackground rec {
+    version = "42.0.0";
+    src = fetchurl {
+      url = "https://github.com/fedoradesign/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-QRy1gUelUf2txyDr1NJ+go6HixhYtOzHomlMINa/baM=";
+    };
+  };
+
+  f43 = fedoraBackground rec {
+    version = "43.0.4";
+    src = fetchurl {
+      url = "https://github.com/fedoradesign/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-/EjGszi6gTpcD5iPpABUsoJeBi31y1QDcFIvbWeq6yM=";
+    };
+  };
 }
diff --git a/pkgs/data/misc/fedora-backgrounds/generic.nix b/pkgs/data/misc/fedora-backgrounds/generic.nix
index 1211a29c9f0e..e03a9c6eea72 100644
--- a/pkgs/data/misc/fedora-backgrounds/generic.nix
+++ b/pkgs/data/misc/fedora-backgrounds/generic.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   coreutils,
+  imagemagick,
 }:
 
 {
@@ -17,17 +18,21 @@ stdenvNoCC.mkDerivation {
 
   dontBuild = true;
 
+  nativeBuildInputs = [
+    imagemagick
+  ];
+
   postPatch = ''
-    for f in default/Makefile extras/Makefile; do
+    for f in $(find . -name 'Makefile*'); do
       substituteInPlace $f \
-        --replace-fail "usr/share" "share" \
-        --replace-fail "/usr/bin/" "" \
-        --replace-fail "/bin/" ""
+        --replace-warn "usr/share" "share" \
+        --replace-warn "/usr/bin/" "" \
+        --replace-warn "/bin/" ""
     done
 
     for f in $(find . -name '*.xml'); do
       substituteInPlace $f \
-        --replace-fail "/usr/share" "$out/share"
+        --replace-warn "/usr/share" "$out/share"
     done;
   '';
 
