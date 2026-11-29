From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xcpc: fix updateScript
Date: Sun, 29 Nov 2026 12:20:36 +0000
Message-ID: <595012.patch.c4bd8d142a8e@nixpkgs.nixlore.dev>
In-Reply-To: <595012@nixpkgs.nixlore.dev>
References: <595012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595012/commits/c4bd8d142a8e65ee0d8d4a8636cb2e7cf62dbe4b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xc/xcpc/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index 4a1dd94e5e70..1909c42494a6 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -30,7 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libepoxy ];
 
-  passthru.updateScript = nix-update-script { };
+  # upstream also has old date tags like xcpc-20070122
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^xcpc-([0-9]+\\.[0-9.]+)$"
+    ];
+  };
 
   postInstall = ''
     install -D $out/share/pixmaps/xcpc.png -t $out/share/icons/hicolor/64x64/apps
