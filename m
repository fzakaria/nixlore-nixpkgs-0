From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kodi: drop unneeded libtool
Date: Wed, 25 Nov 2026 07:58:50 +0000
Message-ID: <592915.patch.e31f679441b7@nixpkgs.nixlore.dev>
In-Reply-To: <592915@nixpkgs.nixlore.dev>
References: <592915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592915/commits/e31f679441b7dd8a38880a501acc953f788a1b70
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the comment, and tried removing it. Still builds!

I did not try to track down when this became unnecessary.
---
 pkgs/applications/video/kodi/unwrapped.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 4095d6a0acdd..d2727000f02a 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -5,7 +5,6 @@
   fetchzip,
   autoconf,
   automake,
-  libtool,
   makeWrapper,
   pkg-config,
   cmake,
@@ -390,7 +389,6 @@ stdenv.mkDerivation (
       pkg-config
       autoconf
       automake
-      # <<< libtool # still needed for some components. Check if that is the case with 19.0 <<<
       jre_headless
       yasm
       gettext
