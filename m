From: "kimhappy" <babtul21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-terminal: pin release channels to packaged version on linux
Date: Tue, 01 Dec 2026 02:24:01 +0000
Message-ID: <595909.patch.a10d227c289f@nixpkgs.nixlore.dev>
In-Reply-To: <595909@nixpkgs.nixlore.dev>
References: <595909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595909/commits/a10d227c289fbdff334634023ad3887b19ced3e2
X-GitHub-Login: kimhappy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warp tries to update itself and shows "A new version is available but
Warp is unable to perform the update" because the Nix store is read-only.
Point WARP_CHANNEL_VERSIONS_PATH at a JSON that reports the packaged
version for every channel, so Warp considers itself up to date.

Signed-off-by: kimhappy <babtul21@gmail.com>
---
 pkgs/by-name/wa/warp-terminal/package.nix | 24 ++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 1ed9dea733b3..931cccf6ab27 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -74,17 +74,31 @@ let
     ]
     ++ lib.optionals waylandSupport [ wayland ];
 
+    # Warp cannot update itself inside the Nix store. Pinning every release
+    # channel to the packaged version hides the "unable to perform the update" banner.
+    channelVersions =
+      let
+        packaged.version = "v${finalAttrs.version}";
+      in
+      builtins.toJSON {
+        stable = packaged;
+        preview = packaged;
+        dev = packaged;
+      };
+
     installPhase = ''
       runHook preInstall
 
       mkdir $out
       cp -r opt usr/* $out
 
-    ''
-    + lib.optionalString waylandSupport ''
-      wrapProgram $out/bin/warp-terminal --set WARP_ENABLE_WAYLAND 1
-    ''
-    + ''
+      mkdir -p $out/share/warp-terminal
+      echo "$channelVersions" > $out/share/warp-terminal/channel_versions.json
+
+      wrapProgram $out/bin/warp-terminal \
+        --set-default WARP_CHANNEL_VERSIONS_PATH $out/share/warp-terminal/channel_versions.json \
+        ${lib.optionalString waylandSupport "--set WARP_ENABLE_WAYLAND 1"}
+
       runHook postInstall
     '';
 
