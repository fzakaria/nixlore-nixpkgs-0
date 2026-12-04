From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stats: fix missing English localization
Date: Fri, 04 Dec 2026 10:09:11 +0000
Message-ID: <597448.patch.42beedae9c0d@nixpkgs.nixlore.dev>
In-Reply-To: <597448@nixpkgs.nixlore.dev>
References: <597448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597448/commits/42beedae9c0dc6259921e7776745a45c28c3f36f
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 254d5510d36f..0fd0fbc627e1 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -318,7 +318,7 @@ stdenv.mkDerivation (finalAttrs: {
       "Stats/Supporting Files/Assets.xcassets"
 
     # Copy localization files
-    find "Stats/Supporting Files" -name '*.lproj' -type d -exec cp -r {} "$app/Contents/Resources/" \;
+    find "Stats/Supporting Files" -maxdepth 1 -name '*.lproj' -type d -exec cp -r {} "$app/Contents/Resources/" \;
 
     # Copy module config plists into each framework's Resources
     for mod in ${lib.concatStringsSep " " modules}; do
