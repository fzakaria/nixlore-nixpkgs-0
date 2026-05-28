From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer: remove OSU_DISABLE_ERROR_REPORTING
Date: Thu, 28 May 2026 10:56:02 +0000
Message-ID: <525168.patch.c0aaf9378a4e@nixpkgs.nixlore.dev>
In-Reply-To: <525168@nixpkgs.nixlore.dev>
References: <525168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525168/commits/c0aaf9378a4e012f2399f6aaf5f13c152b306fc2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 9fbe644f875e..ea37c897ea5c 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -70,14 +70,9 @@ buildDotnetModule rec {
   fixupPhase = ''
     runHook preFixup
 
-    # Disabling error reporting.
-    # https://github.com/ppy/osu/commit/48434dd683d095c42c01def8ff7cb95ce0a85ce4
-    # Unhandled exception. System.ArgumentException: Invalid DSN: No public key provided.
-
     wrapProgram $out/bin/osu! \
       ${lib.optionalString nativeWayland "--set SDL_VIDEODRIVER wayland"} \
-      --set OSU_EXTERNAL_UPDATE_PROVIDER 1 \
-      --set OSU_DISABLE_ERROR_REPORTING 1
+      --set OSU_EXTERNAL_UPDATE_PROVIDER 1
 
     for i in 16 32 48 64 96 128 256 512 1024; do
       install -D ./assets/lazer.png $out/share/icons/hicolor/''${i}x$i/apps/osu.png
