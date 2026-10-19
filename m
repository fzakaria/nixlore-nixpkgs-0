From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] portmaster: make zip archives reproducible
Date: Mon, 19 Oct 2026 13:09:38 +0000
Message-ID: <575990.patch.d38e00cd3b02@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/d38e00cd3b02501ada969cfa07814f6563ef220b
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zip -r adds files in directory listing order, which depends on the
file system, so portmaster.zip and assets.zip differed between builders
although they contained the same files. Add the files in sorted order.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/po/portmaster/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 8037afe48841..66160a16dc7c 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -200,12 +200,13 @@ buildGoModule (finalAttrs: {
     install -m755 $GOPATH/bin/portmaster-core $out/lib/portmaster/
     install -m755 ${portmasterDesktop}/bin/portmaster $out/lib/portmaster/
 
+    # Add the files in a fixed order to make the archives reproducible.
     pushd ${portmasterUI}
-    zip -q -r -9 -X $out/lib/portmaster/portmaster.zip .
+    find . -mindepth 1 -printf '%P\n' | LC_ALL=C sort | zip -q -9 -X -@ $out/lib/portmaster/portmaster.zip
     popd
 
     pushd assets/data
-    zip -q -r -9 -X $out/lib/portmaster/assets.zip .
+    find . -mindepth 1 -printf '%P\n' | LC_ALL=C sort | zip -q -9 -X -@ $out/lib/portmaster/assets.zip
     popd
 
     for size in 128 256 512; do
