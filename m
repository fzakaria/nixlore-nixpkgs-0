From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] epick: drop
Date: Sat, 07 Feb 2026 12:36:07 +0000
Message-ID: <487943.patch.c87bd60cec7b@nixpkgs.nixlore.dev>
In-Reply-To: <487943@nixpkgs.nixlore.dev>
References: <487943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487943/commits/c87bd60cec7b0efcf1819bfe1f4483515d5cd14f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epick/package.nix | 63 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/ep/epick/package.nix

diff --git a/pkgs/by-name/ep/epick/package.nix b/pkgs/by-name/ep/epick/package.nix
deleted file mode 100644
index 57b4a5736d7f..000000000000
--- a/pkgs/by-name/ep/epick/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  stdenv,
-  pkg-config,
-  expat,
-  fontconfig,
-  freetype,
-  libGL,
-  libxrandr,
-  libxi,
-  libxcursor,
-  libx11,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "epick";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "vv9k";
-    repo = "epick";
-    # Upstream has rewritten tags on multiple occasions.
-    rev = "14ee92e049780406fffdc1e4a83bf1433775663f";
-    sha256 = "sha256-gjqAQrGJ9KFdzn2a3fOgu0VJ9zrX5stsbzriOGJaD/4=";
-  };
-
-  cargoHash = "sha256-r/0aNzU8jm2AqiZWq4plxXY/H7qKVC8nEI9BwOUKCdA=";
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    pkg-config
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    expat
-    fontconfig
-    freetype
-    libx11
-    libxcursor
-    libxi
-    libxrandr
-  ];
-
-  postInstall = ''
-    install -Dm444 assets/epick.desktop -t $out/share/applications
-    install -Dm444 assets/icon.svg $out/share/icons/hicolor/scalable/apps/epick.svg
-    install -Dm444 assets/icon.png $out/share/icons/hicolor/48x48/apps/epick.png
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf $out/bin/epick --add-rpath ${lib.makeLibraryPath [ libGL ]}
-  '';
-
-  meta = {
-    description = "Simple color picker that lets the user create harmonic palettes with ease";
-    homepage = "https://github.com/vv9k/epick";
-    changelog = "https://github.com/vv9k/epick/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "epick";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c2081a49b5b..3d6e1e019ea7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -643,6 +643,7 @@ mapAliases {
   encodings = font-encodings; # Added 2026-01-19
   enyo-doom = throw "'enyo-doom' has been renamed to/replaced by 'enyo-launcher'"; # Converted to throw 2025-10-27
   epapirus-icon-theme = throw "'epapirus-icon-theme' has been removed because 'papirus-icon-theme' no longer supports building with elementaryOS icon support"; # Added 2025-06-15
+  epick = throw "'epick' has been removed as it has been unmaintained upstream since November 2022"; # Added 2026-02-07
   eris-go = throw "'eris-go' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   eriscmd = throw "'eriscmd' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   erlang-ls = throw "'erlang-ls' has been removed as it has been archived upstream. Consider using 'erlang-language-platform' instead"; # Added 2025-10-02
