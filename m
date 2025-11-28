From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kodi: fixup
Date: Fri, 28 Nov 2025 18:22:29 +0000
Message-ID: <466014.patch.f33e202fe031@nixpkgs.nixlore.dev>
In-Reply-To: <466014@nixpkgs.nixlore.dev>
References: <466014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466014/commits/f33e202fe0315d56a7df394fe85cb5d2ace3fa58
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/applications/video/kodi/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/wrapper.nix b/pkgs/applications/video/kodi/wrapper.nix
index 3f48477ca180..8f9a051e11ab 100644
--- a/pkgs/applications/video/kodi/wrapper.nix
+++ b/pkgs/applications/video/kodi/wrapper.nix
@@ -33,9 +33,9 @@ let
   # E.g. sendtokodi asks to add deno. See any addon that supplies `passthru.pathPackages`.
   pathPackages =
     let
-      addonsHavingPathPackages = lib.filter (addon: addon ? pathPackages) addons;
+      addonsHavingPathPackages = lib.filter (addon: addon ? passthru.pathPackages) addons;
     in
-    lib.flatten (map (addon: addon.pathPackages) addonsHavingPathPackages);
+    lib.flatten (map (addon: addon.passthru.pathPackages) addonsHavingPathPackages);
 in
 
 buildEnv {
