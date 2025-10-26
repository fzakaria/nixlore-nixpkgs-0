From: "bingbongboink" <lmsmallidge@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onscripter-en: reinit at 2025-06-08
Date: Sun, 26 Oct 2025 22:50:33 +0000
Message-ID: <456025.patch.bcd459b09a0b@nixpkgs.nixlore.dev>
In-Reply-To: <456025@nixpkgs.nixlore.dev>
References: <456025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456025/commits/bcd459b09a0bb29526914b57c478689b60e4bbf9
X-GitHub-Login: bingbongboink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onscripter-en/package.nix | 61 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |  1 -
 2 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/on/onscripter-en/package.nix

diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
new file mode 100644
index 000000000000..9dc4e86564df
--- /dev/null
+++ b/pkgs/by-name/on/onscripter-en/package.nix
@@ -0,0 +1,61 @@
+{
+  SDL,
+  SDL_image,
+  SDL_mixer,
+  SDL_ttf,
+  fetchFromGitHub,
+  freetype,
+  lib,
+  libjpeg,
+  libogg,
+  libpng,
+  libvorbis,
+  pkg-config,
+  smpeg,
+  stdenv,
+  libx11,
+}:
+
+stdenv.mkDerivation {
+  pname = "onscripter-en";
+  version = "2025-06-08";
+
+  src = fetchFromGitHub {
+    owner = "Galladite27";
+    repo = "ONScripter-EN";
+    tag = "2025-06-08";
+    hash = "sha256-yP4ZzNvh2jUZ5NAWYFhgxxfZ+3SOMj2x/rQjw66yr8s=";
+  };
+
+  nativeBuildInputs = [
+    SDL
+    pkg-config
+    smpeg
+  ];
+
+  buildInputs = [
+    SDL
+    SDL_image
+    SDL_mixer
+    SDL_ttf
+    freetype
+    libjpeg
+    libpng
+    libogg
+    libvorbis
+    libx11
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/Galladite27/ONScripter-EN";
+    description = "Visual novel scripting engine, with support for English and Japanese.";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "onscripter-en";
+    maintainers = with lib.maintainers; [
+      Freikugel
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a2fe24a88240..abb66cea659c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1115,7 +1115,6 @@ mapAliases {
   onevpl-intel-gpu = throw "'onevpl-intel-gpu' has been renamed to/replaced by 'vpl-gpu-rt'"; # Converted to throw 2025-10-27
   onlyoffice-bin = throw "'onlyoffice-bin' has been renamed to/replaced by 'onlyoffice-desktopeditors'"; # Converted to throw 2025-10-27
   onlyoffice-bin_latest = throw "'onlyoffice-bin_latest' has been renamed to/replaced by 'onlyoffice-bin'"; # Converted to throw 2025-10-27
-  onscripter-en = throw "onscripter-en has been removed due to lack of maintenance in both upstream and Nixpkgs; onscripter is available instead"; # Added 2025-10-17
   onthespot = throw "onethespot has been removed due to lack of upstream maintenance"; # Added 2025-09-26
   opae = throw "opae has been removed because it has been marked as broken since June 2023."; # Added 2025-10-11
   open-timeline-io = lib.warnOnInstantiate "'open-timeline-io' has been renamed to 'opentimelineio'" opentimelineio; # Added 2025-08-10
