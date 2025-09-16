From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] godot: fix update script
Date: Tue, 16 Sep 2025 13:36:18 +0000
Message-ID: <443435.patch.255e6d61d140@nixpkgs.nixlore.dev>
In-Reply-To: <443435@nixpkgs.nixlore.dev>
References: <443435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443435/commits/255e6d61d14061476310b8fdd8160a83b9f57080
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/export-templates-bin.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/tools/godot/export-templates-bin.nix b/pkgs/development/tools/godot/export-templates-bin.nix
index 829b898b80be..d6fe6890c281 100644
--- a/pkgs/development/tools/godot/export-templates-bin.nix
+++ b/pkgs/development/tools/godot/export-templates-bin.nix
@@ -39,9 +39,6 @@ let
       mv templates "$templates/$version"
     '';
 
-    # this allows update-source-version to work
-    passthru.src = self;
-
     meta = {
       inherit (godot.meta)
         changelog
