From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] dockerTools.streamLayeredImage: run python with -P
Date: Tue, 17 Nov 2026 18:55:41 +0000
Message-ID: <589612.patch.099e27613354@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/099e27613354abde94009ad0256938fc35b68432
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/docker/auto-layer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/auto-layer.nix b/pkgs/build-support/docker/auto-layer.nix
index cc28eb94bae1..c432923899f1 100644
--- a/pkgs/build-support/docker/auto-layer.nix
+++ b/pkgs/build-support/docker/auto-layer.nix
@@ -48,5 +48,5 @@ runCommand "layers.json"
 
     jq .graph "$NIX_ATTRS_JSON_FILE" > referencesGraph
     ${lib.optionalString debug "export DEBUG=1"}
-    python3 ${./auto-layer.py} referencesGraph $excludePathsFile $availableLayers > $out
+    python3 -P ${./auto-layer.py} referencesGraph $excludePathsFile $availableLayers > $out
   ''
