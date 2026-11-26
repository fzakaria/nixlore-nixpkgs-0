From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] speexdsp: enable structuredAttrs
Date: Thu, 26 Nov 2026 17:27:31 +0000
Message-ID: <593732.patch.7dee5958f5ea@nixpkgs.nixlore.dev>
In-Reply-To: <593732@nixpkgs.nixlore.dev>
References: <593732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593732/commits/7dee5958f5eaf57e87867dac785ab25ffa2a7bef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/speexdsp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/speexdsp/default.nix b/pkgs/development/libraries/speexdsp/default.nix
index df51dcdead1c..e86ca40b56df 100644
--- a/pkgs/development/libraries/speexdsp/default.nix
+++ b/pkgs/development/libraries/speexdsp/default.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals withFftw3 [ "--with-fft=gpl-fftw3" ]
     ++ lib.optional stdenv.hostPlatform.isAarch64 "--disable-neon";
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.speex.org/";
     description = "Open Source/Free Software patent-free audio compression format designed for speech";
