From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbofihe: mark as broken on aarch64
Date: Sun, 15 Nov 2026 22:10:19 +0000
Message-ID: <588775.patch.b94a0dbdd8ef@nixpkgs.nixlore.dev>
In-Reply-To: <588775@nixpkgs.nixlore.dev>
References: <588775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588775/commits/b94a0dbdd8efae55b20f24d6873386bda347f50a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbofihe/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jb/jbofihe/package.nix b/pkgs/by-name/jb/jbofihe/package.nix
index 8bd66a04af6d..976a56739ae2 100644
--- a/pkgs/by-name/jb/jbofihe/package.nix
+++ b/pkgs/by-name/jb/jbofihe/package.nix
@@ -42,5 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/lojban/jbofihe";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ chkno ];
+    # ld: unaligned pointer(s) for architecture arm64
+    broken = stdenv.hostPlatform.isAarch64;
   };
 })
