From: "Thomas Zahner" <thomas.zahner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synth: drop
Date: Sat, 15 Nov 2025 22:04:14 +0000
Message-ID: <462054.patch.f3eae5e7dc70@nixpkgs.nixlore.dev>
In-Reply-To: <462054@nixpkgs.nixlore.dev>
References: <462054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462054/commits/f3eae5e7dc707e6b05b78fc6e3a11cd7a94b9ddf
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project no longer compiled with Rust 1.90 as it made use
of the removed concat_idents! macro and the project is no longer maintained:
https://github.com/shuttle-hq/synth/issues/455#issuecomment-2730063806
---
 pkgs/by-name/sy/synth/package.nix | 34 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/sy/synth/package.nix

diff --git a/pkgs/by-name/sy/synth/package.nix b/pkgs/by-name/sy/synth/package.nix
deleted file mode 100644
index baa1bd3b9c76..000000000000
--- a/pkgs/by-name/sy/synth/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "synth";
-  version = "0.6.9";
-
-  src = fetchFromGitHub {
-    owner = "shuttle-hq";
-    repo = "synth";
-    rev = "v${version}";
-    sha256 = "sha256-/z2VEfeCCuffxlMh4WOpYkMSAgmh+sbx3ajcD5d4DdE=";
-  };
-
-  cargoHash = "sha256-sJSU85f4bLh89qo8fojWJNfJ9t7i/Hlg5pnLcxcwKt4=";
-
-  checkFlags = [
-    # https://github.com/shuttle-hq/synth/issues/309
-    "--skip=docs_blog_2021_08_31_seeding_databases_tutorial_dot_md"
-  ];
-
-  # requires unstable rust features
-  RUSTC_BOOTSTRAP = 1;
-
-  meta = with lib; {
-    description = "Tool for generating realistic data using a declarative data model";
-    homepage = "https://github.com/getsynth/synth";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c271011663e8..a9784c3c85ba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1492,6 +1492,7 @@ mapAliases {
   syncthing-tray = throw "syncthing-tray has been removed because it is broken and unmaintained"; # Added 2025-05-18
   syncthingtray-qt6 = throw "'syncthingtray-qt6' has been renamed to/replaced by 'syncthingtray'"; # Converted to throw 2025-10-27
   syndicate_utils = throw "'syndicate_utils' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
+  synth = throw "'synth' has been removed because it is unmaintained"; # Added 2025-11-15
   system = warnAlias "'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'" stdenv.hostPlatform.system; # Converted to warning 2025-10-28
   t1lib = throw "'t1lib' has been removed as it was broken and unmaintained upstream."; # Added 2025-06-11
   tamgamp.lv2 = tamgamp-lv2; # Added 2025-09-27
