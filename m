From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: add patch to use pcre2
Date: Mon, 19 Oct 2026 20:43:41 +0000
Message-ID: <576115.patch.d66ed6297bf6@nixpkgs.nixlore.dev>
In-Reply-To: <576115@nixpkgs.nixlore.dev>
References: <576115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576115/commits/d66ed6297bf61b462bd015b49736701be1a6956b
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch from Arch Linux

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/video/kodi/unwrapped.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 10d214e37a4e..32265a9b47bf 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -20,7 +20,7 @@
   avahi,
   lame,
   gettext,
-  pcre-cpp,
+  pcre2,
   yajl,
   fribidi,
   which,
@@ -263,6 +263,15 @@ stdenv.mkDerivation (
         url = "https://github.com/xbmc/xbmc/commit/29492cbd20d4c90a9c00a30ab525d4d0e81a968b.patch";
         hash = "sha256-WNaODPCtRfn30jVU5HbBnAO2Vl/MQp2CYmKOTTyDGZI=";
       })
+
+      # Upstream only support pcre-cpp which is deprecated and to be removed
+      # from nixpkgs. This patch moves all usages to pcre2
+      # See https://github.com/xbmc/xbmc/issues/23184
+      (fetchpatch {
+        name = "kodi-21.3-pcre2.patch";
+        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/kodi/-/raw/9fdc116256e7c610e2045d5bc6fb3c234234a88d/kodi-21.3-pcre2.patch";
+        hash = "sha256-PJXfuZl8f4WfTjtL5CFMDEQuB40tlTWu7LvkBUeX5DE=";
+      })
     ];
 
     # make  derivations declared in the let binding available here, so
@@ -287,7 +296,7 @@ stdenv.mkDerivation (
       boost
       libmicrohttpd
       gettext
-      pcre-cpp
+      pcre2
       yajl
       fribidi
       libva
