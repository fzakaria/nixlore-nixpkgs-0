From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] soundfont-generaluser: move & rename
Date: Mon, 23 Feb 2026 12:54:11 +0000
Message-ID: <493308.patch.552c8cbd2ebf@nixpkgs.nixlore.dev>
In-Reply-To: <493308@nixpkgs.nixlore.dev>
References: <493308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493308/commits/552c8cbd2ebf9fa9a39477ab924c00a27bae817b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/soundfont-generaluser-gs/package.nix   | 31 +++++++++++++++++++
 .../so/soundfont-generaluser/package.nix      | 31 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 32 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/so/soundfont-generaluser-gs/package.nix
 delete mode 100644 pkgs/by-name/so/soundfont-generaluser/package.nix

diff --git a/pkgs/by-name/so/soundfont-generaluser-gs/package.nix b/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
new file mode 100644
index 000000000000..dc4ee29d3737
--- /dev/null
+++ b/pkgs/by-name/so/soundfont-generaluser-gs/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "soundfont-generaluser-gs";
+  version = "2.0.2-unstable-2025-04-21";
+
+  src = fetchFromGitHub {
+    owner = "mrbumpy409";
+    repo = "GeneralUser-GS";
+    rev = "74d4cfe4042a61ddab17d4f86dbccd9d2570eb2a";
+    hash = "sha256-I27l8F/BFAo6YSNbtAV14AKVsPIJTHFG2eGudseWmjo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src/GeneralUser-GS.sf2 $out/share/soundfonts/GeneralUser-GS.sf2
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "General MIDI SoundFont with a low memory footprint";
+    homepage = "https://www.schristiancollins.com/generaluser.php";
+    license = lib.licenses.generaluser;
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/so/soundfont-generaluser/package.nix b/pkgs/by-name/so/soundfont-generaluser/package.nix
deleted file mode 100644
index 72be24893163..000000000000
--- a/pkgs/by-name/so/soundfont-generaluser/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "generaluser";
-  version = "2.0.2-unstable-2025-04-21";
-
-  src = fetchFromGitHub {
-    owner = "mrbumpy409";
-    repo = "GeneralUser-GS";
-    rev = "74d4cfe4042a61ddab17d4f86dbccd9d2570eb2a";
-    hash = "sha256-I27l8F/BFAo6YSNbtAV14AKVsPIJTHFG2eGudseWmjo=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 $src/GeneralUser-GS.sf2 $out/share/soundfonts/GeneralUser-GS.sf2
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "General MIDI SoundFont with a low memory footprint";
-    homepage = "https://www.schristiancollins.com/generaluser.php";
-    license = lib.licenses.generaluser;
-    maintainers = with lib.maintainers; [ keenanweaver ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a69895799605..311e41351ee7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1771,6 +1771,7 @@ mapAliases {
   somatic-sniper = throw "somatic-sniper has been removed as it was archived in 2020 and fails to build."; # Added 2025-10-14
   sonusmix = throw "'sonusmix' has been removed due to lack of maintenance"; # Added 2025-08-27
   soulseekqt = throw "'soulseekqt' has been removed due to lack of maintenance in Nixpkgs in a long time. Consider using 'nicotine-plus' or 'slskd' instead."; # Added 2025-06-07
+  soundfont-generaluser = warnAlias "'soundfont-generaluser' has been renamed to 'soundfont-generaluser-gs'" soundfont-generaluser-gs; # Added 2026-02-26
   soundkonverter = throw "'soundkonverter' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   soundmodem = throw "'soundmodem' was removed due to lack of maintenance and relying on gtk2"; # Added 2025-12-02
   soundOfSorting = throw "'soundOfSorting' has been renamed to/replaced by 'sound-of-sorting'"; # Converted to throw 2025-10-27
