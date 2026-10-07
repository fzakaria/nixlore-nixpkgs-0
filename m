From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] gnuradio: drop libsodium from gr-wavelet
Date: Wed, 07 Oct 2026 13:45:25 +0000
Message-ID: <571327.patch.6b9499c0ec0b@nixpkgs.nixlore.dev>
In-Reply-To: <571327@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327/commits/6b9499c0ec0b052e4f0d7abd74d0b2833cb96156
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnuradio has never referenced libsodium anywhere in its history.
gr-wavelet only needs gsl.
---
 pkgs/applications/radio/gnuradio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
index 686d39b1d4d7..edb0f432bffe 100644
--- a/pkgs/applications/radio/gnuradio/default.nix
+++ b/pkgs/applications/radio/gnuradio/default.nix
@@ -27,7 +27,6 @@
   SDL,
   gsl,
   soapysdr,
-  libsodium,
   libsndfile,
   libunwind,
   thrift,
@@ -240,7 +239,6 @@ let
       cmakeEnableFlag = "GR_WAVELET";
       runtime = [
         gsl
-        libsodium
       ];
     };
     gr-zeromq = {
