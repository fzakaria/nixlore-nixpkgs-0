From: "Qiming Chu" <cchuqiming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yosys: add meta.mainProgram to withPlugins
Date: Tue, 30 Dec 2025 15:20:23 +0000
Message-ID: <475338.patch.5768ab9e1292@nixpkgs.nixlore.dev>
In-Reply-To: <475338@nixpkgs.nixlore.dev>
References: <475338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475338/commits/5768ab9e1292fb31aebf9433545342e1f493c7e1
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Set withPlugins meta.mainProgram to "yosys" for proper binary
identification

Signed-off-by: Qiming Chu <cchuqiming@gmail.com>
---
 pkgs/by-name/yo/yosys/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index bd4d637727c6..f70bbde3d051 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -76,6 +76,7 @@ let
           --set NIX_YOSYS_PLUGIN_DIRS $out/share/yosys/plugins \
           ${module_flags}
       '';
+      meta.mainProgram = "yosys";
     });
 
   allPlugins = {
