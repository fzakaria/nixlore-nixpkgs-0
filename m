From: "Emin" <me@emin.chat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys: set YOSYS_PLUGIN_PATH
Date: Mon, 02 Mar 2026 03:31:25 +0000
Message-ID: <495693.patch.60270b0be261@nixpkgs.nixlore.dev>
In-Reply-To: <495693@nixpkgs.nixlore.dev>
References: <495693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495693/commits/60270b0be261410e66cda73cc975e6b8a2ecd14d
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows `plugin -i slang.so` (and similar) to work in TCL scripts
without requiring an absolute path to the plugin.

Signed-off-by: Emin <me@emin.chat>
---
 pkgs/by-name/yo/yosys/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 915812d9f7d0..5c2d4cb9c020 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -50,6 +50,7 @@ let
       postBuild = ''
         wrapProgram $out/bin/yosys \
           --set YOSYS_PATH $out/share/yosys \
+          --set YOSYS_PLUGIN_PATH ${pluginPath} \
           ${module_flags}
       '';
       meta.mainProgram = "yosys";
