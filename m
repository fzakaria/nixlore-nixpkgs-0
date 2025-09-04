From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdomirror: drop
Date: Thu, 04 Sep 2025 04:34:41 +0000
Message-ID: <440051.patch.6c8714164bd4@nixpkgs.nixlore.dev>
In-Reply-To: <440051@nixpkgs.nixlore.dev>
References: <440051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440051/commits/6c8714164bd421b4d45fd38626a2feb1c3d36d8a
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdomirror/package.nix | 65 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/wd/wdomirror/package.nix

diff --git a/pkgs/by-name/wd/wdomirror/package.nix b/pkgs/by-name/wd/wdomirror/package.nix
deleted file mode 100644
index fe1599638f79..000000000000
--- a/pkgs/by-name/wd/wdomirror/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  wayland,
-  wayland-protocols,
-  fetchpatch,
-  wayland-scanner,
-}:
-
-stdenv.mkDerivation {
-  pname = "wdomirror";
-  version = "0-unstable-2021-01-08";
-
-  src = fetchFromGitHub {
-    owner = "progandy";
-    repo = "wdomirror";
-    rev = "e4a4934e6f739909fbf346cbc001c72690b5c906";
-    sha256 = "1fz0sajhdjqas3l6mpik8w1k15wbv65hgh9r9vdgfqvw5l6cx7jv";
-  };
-
-  patches = [
-    # https://github.com/progandy/wdomirror/pull/7
-    (fetchpatch {
-      url = "https://github.com/progandy/wdomirror/commit/142632208e9ea2b4a4ebd784532efdb8cad7b87c.patch";
-      hash = "sha256-MG71IEwRAjjacAkRoB7Tn45+FbY7LAqTDkVJkoWuQUU=";
-    })
-  ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    wayland
-    wayland-protocols
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -m755 -D wdomirror $out/bin/wdomirror
-    runHook postInstall
-  '';
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace "werror=true" "werror=false"
-  '';
-
-  meta = with lib; {
-    description = "Mirrors an output of a wlroots compositor to a window";
-    homepage = "https://github.com/progandy/wdomirror";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ jpas ];
-    mainProgram = "wdomirror";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c47470549d1e..84bf5b0f3bf3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2456,6 +2456,7 @@ mapAliases {
   wkhtmltopdf-bin = wkhtmltopdf; # Added 2024-07-17
   wlroots_0_16 = throw "'wlroots_0_16' has been removed in favor of newer versions"; # Added 2024-07-14
   wlroots = wlroots_0_19; # wlroots is unstable, we must keep depending on 'wlroots_0_*', convert to package after a stable(1.x) release
+  wdomirror = throw "'wdomirror' has been removed as it is unmaintained upstream, Consider using 'wl-mirror' instead"; # Added 2025-09-04
   wordpress6_3 = throw "'wordpress6_3' has been removed in favor of the latest version"; # Added 2024-08-03
   wordpress6_4 = throw "'wordpress6_4' has been removed in favor of the latest version"; # Added 2024-08-03
   wordpress6_5 = wordpress_6_5; # Added 2024-08-03
