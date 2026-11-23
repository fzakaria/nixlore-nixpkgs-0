From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] buildMozillaMach: use nss_esr for 153
Date: Mon, 23 Nov 2026 23:21:31 +0000
Message-ID: <592322.patch.51e55bd4fde2@nixpkgs.nixlore.dev>
In-Reply-To: <592322@nixpkgs.nixlore.dev>
References: <592322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592322/commits/51e55bd4fde2419999474edd03b6f5af25eb85d0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-mozilla-mach/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 10b58e26ab4d..47d017620a88 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -583,7 +583,7 @@ buildStdenv.mkDerivation {
       pixman
       xorgproto
       zlib
-      (if (lib.versionAtLeast version "144") then nss_latest else nss_esr)
+      (if (lib.versionAtLeast version "154") then nss_latest else nss_esr)
     ]
     ++ lib.optional withALSA alsa-lib
     ++ lib.optional withJACK libjack2
