From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: use mold over ld.gold
Date: Thu, 10 Dec 2026 23:53:20 +0000
Message-ID: <600559.patch.99103fe226cd@nixpkgs.nixlore.dev>
In-Reply-To: <600559@nixpkgs.nixlore.dev>
References: <600559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600559/commits/99103fe226cdee1ef630c66d81189dfb3a964126
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream defaults to ld.gold, but mold is a supported alternative.
GNU gold is deprecated so use mold instead.
---
 pkgs/applications/video/kodi/unwrapped.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index b9c16ec5cedf..bf833cdfbcc6 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -25,6 +25,7 @@
   yajl,
   fribidi,
   which,
+  mold,
   openssl,
   gperf,
   tinyxml,
@@ -411,6 +412,7 @@ stdenv.mkDerivation (
       cmake
       doxygen
       makeWrapper
+      mold
       which
       pkg-config
       autoconf
@@ -447,6 +449,7 @@ stdenv.mkDerivation (
       # LibreElec (minimal distro for kodi) uses the equivalent to this.
       "-DGIT_VERSION=${finalAttrs.version}-${finalAttrs.kodiReleaseName}"
       "-DENABLE_EVENTCLIENTS=ON"
+      "-DENABLE_MOLD=ON"
       "-DENABLE_INTERNAL_CROSSGUID=OFF"
       "-DENABLE_INTERNAL_RapidJSON=OFF"
       "-DENABLE_OPTICAL=${if opticalSupport then "ON" else "OFF"}"
