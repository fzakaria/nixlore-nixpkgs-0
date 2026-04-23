From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos-test-driver: reduce unnecessary rebuilds for now
Date: Thu, 23 Apr 2026 09:56:48 +0000
Message-ID: <512733.patch.ea9c3ae589bd@nixpkgs.nixlore.dev>
In-Reply-To: <512733@nixpkgs.nixlore.dev>
References: <512733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512733/commits/ea9c3ae589bdb113a62367ff84c244fe30bc0b57
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 32b2c1af2587..77638397d11c 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -61,15 +61,15 @@ buildPythonApplication {
     util-linux
     vde2
   ]
+  ++ lib.optionals stdenv.isLinux [
+    vhost-device-vsock
+  ]
   ++ lib.optionals enableNspawn [
     systemd
   ]
   ++ lib.optionals enableOCR [
     imagemagick_light
     tesseract4
-  ]
-  ++ lib.optionals stdenv.isLinux [
-    vhost-device-vsock
   ];
 
   # containers test requires extra nix features that are not available in ofborg.
