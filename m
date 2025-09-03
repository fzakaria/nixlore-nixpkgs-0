From: "Rafalb8" <rafalb8@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add vsmodinstall-handler
Date: Wed, 03 Sep 2025 07:09:48 +0000
Message-ID: <439773.patch.9f28f25dac04@nixpkgs.nixlore.dev>
In-Reply-To: <439773@nixpkgs.nixlore.dev>
References: <439773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439773/commits/9f28f25dac04c67114f5baa3da42b779ca3f433e
X-GitHub-Login: rafalb8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index dec4ab0b33b3..58760acab935 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -62,6 +62,16 @@ stdenv.mkDerivation rec {
       comment = "Innovate and explore in a sandbox world";
       categories = [ "Game" ];
     })
+
+    (makeDesktopItem {
+      name = "vsmodinstall-handler";
+      desktopName = "Vintage Story 1-click Mod Install Handler";
+      comment = "Handler for vintagestorymodinstall:// URI scheme";
+      exec = "vintagestory -i %u";
+      mimeTypes = [ "x-scheme-handler/vintagestorymodinstall" ];
+      noDisplay = true;
+      terminal = false;
+    })
   ];
 
   installPhase = ''
