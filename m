From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waon: drop
Date: Thu, 13 Aug 2026 17:40:44 +0000
Message-ID: <552363.patch.ef71376b272b@nixpkgs.nixlore.dev>
In-Reply-To: <552363@nixpkgs.nixlore.dev>
References: <552363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552363/commits/ef71376b272b8cf60487c4966408baaa28b723b2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waon has a hard dependency on gtk 2, which is being removed from
nixpkgs. given that the last commit upstream was eleven years ago, this
is unlikely to change.

this seems like a cool program, but alas.
---
 pkgs/by-name/wa/waon/package.nix | 46 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/wa/waon/package.nix

diff --git a/pkgs/by-name/wa/waon/package.nix b/pkgs/by-name/wa/waon/package.nix
deleted file mode 100644
index cc637ee384c0..000000000000
--- a/pkgs/by-name/wa/waon/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fftw,
-  gtk2,
-  libao,
-  libsamplerate,
-  libsndfile,
-  ncurses,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "waon";
-  version = "0.11";
-
-  src = fetchFromGitHub {
-    owner = "kichiki";
-    repo = "waon";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1xmq8d2rj58xbp4rnyav95y1vnz3r9s9db7xxfa2rd0ilq0ps4y7";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    fftw
-    gtk2
-    libao
-    libsamplerate
-    libsndfile
-    ncurses
-  ];
-
-  installPhase = ''
-    install -Dt $out/bin waon pv gwaon
-  '';
-
-  meta = {
-    description = "Wave-to-Notes transcriber";
-    homepage = "https://kichiki.github.io/WaoN/";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.puckipedia ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dfa8982076c3..a2eb3de94d4a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2542,6 +2542,7 @@ mapAliases {
   w_scan = throw "'w_scan' has been removed due to lack of upstream maintenance"; # Added 2025-08-29
   waitron = throw "'waitron' has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   wakatime = throw "'wakatime' has been renamed to/replaced by 'wakatime-cli'"; # Converted to throw 2025-10-27
+  waon = throw "'waon' has been removed as it was unmaintained upstream and depended on the deprecated GTK 2 engine"; # Added 2026-08-13
   wapp = throw "'wapp' has been renamed to/replaced by 'tclPackages.wapp'"; # Converted to throw 2025-10-27
   warmux = throw "'warmux' has been removed as it is unmaintained and broken"; # Added 2025-11-03
   warp-plus = throw "'warp-plus' has been removed as it is unmaintained and broken"; # Added 2026-07-05
