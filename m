From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reaper-sws-extension: fix darwin eval
Date: Mon, 06 Oct 2025 16:06:08 +0000
Message-ID: <449183.patch.24f0b50927e1@nixpkgs.nixlore.dev>
In-Reply-To: <449183@nixpkgs.nixlore.dev>
References: <449183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449183/commits/24f0b50927e13873a91e8080d31f042aec456e52
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reaper-sws-extension/darwin.nix  | 8 +++++---
 pkgs/by-name/re/reaper-sws-extension/package.nix | 1 -
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/reaper-sws-extension/darwin.nix b/pkgs/by-name/re/reaper-sws-extension/darwin.nix
index 25faa71693d6..3011ad5e7ee6 100644
--- a/pkgs/by-name/re/reaper-sws-extension/darwin.nix
+++ b/pkgs/by-name/re/reaper-sws-extension/darwin.nix
@@ -41,12 +41,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       })
     ];
 
-  dontUnpack = true;
+  unpackCmd = ''
+    cp $curSrc $(stripHash $curSrc)
+  '';
 
   installPhase = ''
     runHook preInstall
-    install -D *.py -t $out/Scripts
-    install -D *.dylib -t $out/UserPlugins
+    install -D -t $out/Scripts *.py
+    install -D -t $out/UserPlugins *.dylib
     runHook postInstall
   '';
 })
diff --git a/pkgs/by-name/re/reaper-sws-extension/package.nix b/pkgs/by-name/re/reaper-sws-extension/package.nix
index fe563e260a99..f4f2a33aadee 100644
--- a/pkgs/by-name/re/reaper-sws-extension/package.nix
+++ b/pkgs/by-name/re/reaper-sws-extension/package.nix
@@ -25,6 +25,5 @@ callPackage p {
       "x86_64-darwin"
       "aarch64-darwin"
     ];
-    broken = stdenvNoCC.hostPlatform.isDarwin;
   };
 }
