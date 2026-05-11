From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] photoqt: mark as broken on darwin
Date: Mon, 11 May 2026 12:41:46 +0000
Message-ID: <519021.patch.d8918bb9d8de@nixpkgs.nixlore.dev>
In-Reply-To: <519021@nixpkgs.nixlore.dev>
References: <519021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519021/commits/d8918bb9d8de5a99fb61d25eb6e24510f4b166ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoqt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ph/photoqt/package.nix b/pkgs/by-name/ph/photoqt/package.nix
index d0c41b7a59ff..afb3330c9351 100644
--- a/pkgs/by-name/ph/photoqt/package.nix
+++ b/pkgs/by-name/ph/photoqt/package.nix
@@ -76,5 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "photoqt";
     maintainers = with lib.maintainers; [ wegank ];
     platforms = lib.platforms.unix;
+    # cplusplus/singletons/scripts/pqc_scriptsimages.cpp:1740:19: error: no matching function for call to 'setxattr'
+    badPlatforms = lib.platforms.darwin;
   };
 })
