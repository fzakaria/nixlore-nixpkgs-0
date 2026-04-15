From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xorg-server: comment on xvfb and mass rebuilds
Date: Wed, 15 Apr 2026 05:56:58 +0000
Message-ID: <510184.patch.c652ef26f955@nixpkgs.nixlore.dev>
In-Reply-To: <510184@nixpkgs.nixlore.dev>
References: <510184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510184/commits/c652ef26f95558ca47ddcd56f1662897b8087d00
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: whispers <whispersofthedawn@duck.com>
---
 pkgs/by-name/xo/xorg-server/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index e1c04838b820..5c63319bb74e 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -57,6 +57,9 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xorg-server";
+  # `xvfb` inherits `version` and `src` from here, leading to many rebuilds. If
+  # necessary, these can be moved out of lockstep in order to merge updates
+  # quickly.
   version = "21.1.22";
 
   outputs = [
