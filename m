From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libva1: fix build
Date: Wed, 13 May 2026 21:22:37 +0000
Message-ID: <519924.patch.96bfc2ebf67c@nixpkgs.nixlore.dev>
In-Reply-To: <519924@nixpkgs.nixlore.dev>
References: <519924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519924/commits/96bfc2ebf67c2113858128f1a1923ea8bb647e57
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libva/1.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libva/1.nix b/pkgs/development/libraries/libva/1.nix
index 95f6bcf688b7..7d71371b1bb5 100644
--- a/pkgs/development/libraries/libva/1.nix
+++ b/pkgs/development/libraries/libva/1.nix
@@ -63,6 +63,9 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "dummy_drv_video_ladir=$(out)/lib/dri" ];
 
+  # error: conflicting types for 'close_display'
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     homepage = "https://www.freedesktop.org/wiki/Software/vaapi/";
     license = lib.licenses.mit;
