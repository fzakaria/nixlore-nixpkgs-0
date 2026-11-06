From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mullvad-browser: add support for speech synthesis
Date: Fri, 06 Nov 2026 11:08:13 +0000
Message-ID: <583975.patch.a261f0ac0761@nixpkgs.nixlore.dev>
In-Reply-To: <583975@nixpkgs.nixlore.dev>
References: <583975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583975/commits/a261f0ac0761e2805da84f0df958066875b9e62f
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-browser/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 728a9025a5e4..9756285aa472 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -55,6 +55,9 @@
   libvaSupport ? mediaSupport,
   libva,
 
+  speechSynthesisSupport ? stdenv.hostPlatform.isLinux,
+  speechd-minimal,
+
   # Extra preferences
   extraPrefs ? "",
 }:
@@ -95,6 +98,7 @@ let
     ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ lib.optionals libvaSupport [ libva ]
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
+    ++ lib.optionals speechSynthesisSupport [ speechd-minimal ]
   );
 
   version = "16.0";
