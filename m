From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishMinimal: rename to fish.minimal
Date: Wed, 15 Apr 2026 16:48:00 +0000
Message-ID: <510353.patch.ac70ebc31f7e@nixpkgs.nixlore.dev>
In-Reply-To: <510353@nixpkgs.nixlore.dev>
References: <510353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510353/commits/ac70ebc31f7ea414844ead0c72feddfee0821425
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids a separate stand-alone package, keeping the definitions in
one file.

The update bot was also often confused, updating fishMinimal instead of
plain fish.
---
 pkgs/by-name/fi/fish/package.nix        | 4 ++++
 pkgs/by-name/fi/fishMinimal/package.nix | 7 -------
 pkgs/top-level/aliases.nix              | 1 +
 3 files changed, 5 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/by-name/fi/fishMinimal/package.nix

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 69127aa37d78..377e460ca7e0 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   coreutils,
   darwin,
+  fish,
   glibcLocales,
   gnused,
   gnugrep,
@@ -386,6 +387,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   passthru = {
+    minimal = fish.override {
+      usePython = false;
+    };
     shellPath = "/bin/fish";
     tests = {
       nixos = lib.optionalAttrs stdenv.hostPlatform.isLinux nixosTests.fish;
diff --git a/pkgs/by-name/fi/fishMinimal/package.nix b/pkgs/by-name/fi/fishMinimal/package.nix
deleted file mode 100644
index 38db86742512..000000000000
--- a/pkgs/by-name/fi/fishMinimal/package.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  fish,
-}:
-
-fish.override {
-  usePython = false;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd1cbe95997e..1fff7c87e021 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -707,6 +707,7 @@ mapAliases {
   firefox-wayland = throw "'firefox-wayland' has been renamed to/replaced by 'firefox'"; # Converted to throw 2025-10-27
   firmwareLinuxNonfree = throw "'firmwareLinuxNonfree' has been renamed to/replaced by 'linux-firmware'"; # Converted to throw 2025-10-27
   fishfight = throw "'fishfight' has been renamed to/replaced by 'jumpy'"; # Converted to throw 2025-10-27
+  fishMinimal = throw "'fishMinimal' has been renamed to 'fish.minimal'"; # Converted 2026-04-15
   fit-trackee = throw "'fit-trackee' has been renamed to/replaced by 'fittrackee'"; # Converted to throw 2025-10-27
   flashrom-stable = throw "'flashrom-stable' has been renamed to/replaced by 'flashprog'"; # Converted to throw 2025-10-27
   flatbuffers_2_0 = throw "'flatbuffers_2_0' has been renamed to/replaced by 'flatbuffers'"; # Converted to throw 2025-10-27
