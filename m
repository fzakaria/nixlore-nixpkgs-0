From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faust2jack: drop
Date: Sat, 08 Aug 2026 18:49:00 +0000
Message-ID: <550558.patch.9d3cd7085d1f@nixpkgs.nixlore.dev>
In-Reply-To: <550558@nixpkgs.nixlore.dev>
References: <550558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550558/commits/9d3cd7085d1fa0e8610da36691e7c9ab7e73f168
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk2, and has not been ported to gtk3

Part of https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/fa/faust2jack/package.nix | 34 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/fa/faust2jack/package.nix

diff --git a/pkgs/by-name/fa/faust2jack/package.nix b/pkgs/by-name/fa/faust2jack/package.nix
deleted file mode 100644
index 01596d27ac84..000000000000
--- a/pkgs/by-name/fa/faust2jack/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  bash,
-  faust,
-  gtk2,
-  jack2,
-  alsa-lib,
-  opencv,
-  libsndfile,
-  which,
-}:
-
-faust.wrapWithBuildEnv {
-
-  baseName = "faust2jack";
-
-  scripts = [
-    "faust2jack"
-    "faust2jackconsole"
-  ];
-
-  buildInputs = [
-    bash # required for some scripts
-  ];
-
-  propagatedBuildInputs = [
-    gtk2
-    jack2
-    alsa-lib
-    opencv
-    libsndfile
-    which
-  ];
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5c79c740216d..1573e74b367d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -793,6 +793,7 @@ mapAliases {
   fastfetchMinimal = warnAlias "'fastfetchMinimal' has been renamed to 'fastfetch-unwrapped'" fastfetch-unwrapped; # Added 2026-05-18
   fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
+  faust2jack = throw "'faust2jack' has been removed, as it depends on GTK2, which is deprecated."; # Added 2026-08-08
   faustPhysicalModeling = warnAlias "'faustPhysicalModeling' has been renamed to 'faust-physicalmodeling'" faust-physicalmodeling; # Added 2026-02-08
   faustStk = throw "'faustStk' has been renamed to/replaced by 'faustPhysicalModeling'"; # Converted to throw 2025-10-27
   fbjni = throw "fbjni has been removed, as it was broken"; # Added 2025-08-25
