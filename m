From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoat-desktop: mark as broken on darwin
Date: Wed, 23 Sep 2026 14:36:27 +0000
Message-ID: <566218.patch.fcfb4f81e9ce@nixpkgs.nixlore.dev>
In-Reply-To: <566218@nixpkgs.nixlore.dev>
References: <566218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566218/commits/fcfb4f81e9ce130727d119901dea30748d34ecaa
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoat-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
index 294eecdda758..32ebc0b263a8 100644
--- a/pkgs/by-name/st/stoat-desktop/package.nix
+++ b/pkgs/by-name/st/stoat-desktop/package.nix
@@ -160,5 +160,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "stoat-desktop";
+    # Never built on darwin since first introduction in nixpkgs
+    # see https://hydra.nixos.org/build/345421674
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
