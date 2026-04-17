From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xvfb: don't update for now
Date: Fri, 17 Apr 2026 14:52:01 +0000
Message-ID: <510931.patch.36f9c8d5f7d2@nixpkgs.nixlore.dev>
In-Reply-To: <510931@nixpkgs.nixlore.dev>
References: <510931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510931/commits/36f9c8d5f7d2eed2f1ea215dc9e499a2dd9d557a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids the rebuild.

(cherry picked from commit 4e3541d101059e19f1a5353150c64bf5adcad524)
---
 pkgs/servers/x11/xorg/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b408c9156370..69c0a1ed832a 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -652,6 +652,13 @@ self: super:
   # xvfb is used by a bunch of things to run tests
   # so try to reduce its reverse closure
   xvfb = super.xorgserver.overrideAttrs (old: {
+    #FIXME: go back to xorg-server version on nixpkgs staging-25.11
+    version = "21.1.21";
+    src = fetchurl {
+      url = "mirror://xorg/individual/xserver/xorg-server-21.1.21.tar.xz";
+      hash = "sha256-wMvlVFs/ZFuuYCS4MNHRFUqVY1BoOk5Ssv/1sPoatRk=";
+    };
+
     configureFlags = [
       "--enable-xvfb"
       "--disable-xorg"
