From: "Mehdi Hassan" <mehdi.h.business@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: fix a2dp sink priority regression
Date: Sun, 28 Jun 2026 12:12:46 +0000
Message-ID: <536278.patch.c7983cb04707@nixpkgs.nixlore.dev>
In-Reply-To: <536278@nixpkgs.nixlore.dev>
References: <536278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536278/commits/c7983cb04707c48ecce55e3ea86f68f78b0cca08
X-GitHub-Login: mehdi-sy-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bluez/bluez#1898
---
 pkgs/by-name/bl/bluez/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 81ec00b045ca..91646deb2d99 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -49,6 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=e60d07255327db3fc4e3a28d7fcc792cd42c34d0";
       hash = "sha256-1uw+5nTjh+t1/L++fRNIlQWblwDwTJifH0EvAn3dym8=";
     })
+    # https://github.com/bluez/bluez/issues/1898
+    (fetchpatch2 {
+      name = "fix-a2dp-sink-priority-regression";
+      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/patch/?id=066a164a524e4983b850f5659b921cb42f84a0e0";
+      hash = "sha256-7n/1Dtoaz0Ll3JL6kDjJGAmu5t04vgYELNMeugHe0Vg=";
+    })
     ./lreadline.patch
   ];
 
