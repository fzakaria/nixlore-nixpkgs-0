From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] speexdsp: enable strictDeps
Date: Thu, 26 Nov 2026 17:27:30 +0000
Message-ID: <593732.patch.9a7ba305cc6c@nixpkgs.nixlore.dev>
In-Reply-To: <593732@nixpkgs.nixlore.dev>
References: <593732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593732/commits/9a7ba305cc6c0332401340416daaeb3e15d0185b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/speexdsp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/speexdsp/default.nix b/pkgs/development/libraries/speexdsp/default.nix
index b900e53a7b63..df51dcdead1c 100644
--- a/pkgs/development/libraries/speexdsp/default.nix
+++ b/pkgs/development/libraries/speexdsp/default.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = lib.optionals withFftw3 [ fftw ];
 
+  strictDeps = true;
+
   configureFlags =
     lib.optionals withFftw3 [ "--with-fft=gpl-fftw3" ]
     ++ lib.optional stdenv.hostPlatform.isAarch64 "--disable-neon";
