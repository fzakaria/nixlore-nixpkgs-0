From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedora-backgrounds: add f39, f40, f41, f42, f43, f44, f45
Date: Sun, 15 Nov 2026 21:44:25 +0000
Message-ID: <588770.patch.f982d7122ec9@nixpkgs.nixlore.dev>
In-Reply-To: <588770@nixpkgs.nixlore.dev>
References: <588770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588770/commits/f982d7122ec9d413389d87af747c5ecf2e460a78
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also updates generic.nix to handle the top-level Makefile layout introduced in Fedora 42+ and bypasses an unnecessary ImageMagick call in f42.
---
 pkgs/data/misc/fedora-backgrounds/default.nix | 56 +++++++++++++++++++
 pkgs/data/misc/fedora-backgrounds/generic.nix | 11 +++-
 2 files changed, 65 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/fedora-backgrounds/default.nix b/pkgs/data/misc/fedora-backgrounds/default.nix
index ca569e3eb16b..cca77e16bc78 100644
--- a/pkgs/data/misc/fedora-backgrounds/default.nix
+++ b/pkgs/data/misc/fedora-backgrounds/default.nix
@@ -69,4 +69,60 @@ in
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
+
+  f44 = fedoraBackground rec {
+    version = "44.0.0";
+    src = fetchurl {
+      url = "https://forge.fedoraproject.org/design/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-r4nyVzZOZ66iG2t/XphQUCapYhgamrVZSmWTijDS0/8=";
+    };
+  };
+
+  f45 = fedoraBackground rec {
+    version = "45.0.4";
+    src = fetchurl {
+      url = "https://forge.fedoraproject.org/design/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
+      hash = "sha256-MELli+gNxPWgK3GedhVBbrn3sLeK6fu7LYsi2TFw19Y=";
+    };
+  };
 }
diff --git a/pkgs/data/misc/fedora-backgrounds/generic.nix b/pkgs/data/misc/fedora-backgrounds/generic.nix
index 1211a29c9f0e..dda7e6f9a650 100644
--- a/pkgs/data/misc/fedora-backgrounds/generic.nix
+++ b/pkgs/data/misc/fedora-backgrounds/generic.nix
@@ -18,17 +18,24 @@ stdenvNoCC.mkDerivation {
   dontBuild = true;
 
   postPatch = ''
-    for f in default/Makefile extras/Makefile; do
+    for f in ${
+      if lib.versionOlder version "42" then "default/Makefile extras/Makefile" else "Makefile"
+    }; do
       substituteInPlace $f \
         --replace-fail "usr/share" "share" \
         --replace-fail "/usr/bin/" "" \
         --replace-fail "/bin/" ""
     done
 
+    ${lib.optionalString (lib.versions.major version == "42") ''
+      substituteInPlace default/Makefile \
+        --replace-fail '$(MAGICK) $(OUTNAME) -alpha off $@' '$(CP) $(OUTNAME) $@'
+    ''}
+
     for f in $(find . -name '*.xml'); do
       substituteInPlace $f \
         --replace-fail "/usr/share" "$out/share"
-    done;
+    done
   '';
 
   installFlags = [
