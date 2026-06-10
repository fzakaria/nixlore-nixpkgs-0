From: "cielavenir" <cielartisan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: make PATH have colon only when extraPath is set
Date: Wed, 10 Jun 2026 10:46:03 +0000
Message-ID: <530305.patch.a8d1c1624984@nixpkgs.nixlore.dev>
In-Reply-To: <530305@nixpkgs.nixlore.dev>
References: <530305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530305/commits/a8d1c1624984583753f0569734878c6680087e76
X-GitHub-Login: cielavenir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.8
---
 pkgs/applications/virtualization/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 9969a1705be5..ae9804604dbe 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -335,7 +335,7 @@ let
           install -Dm755 ./build/docker $out/libexec/docker/docker
 
           makeWrapper $out/libexec/docker/docker $out/bin/docker \
-            --prefix PATH : "$out/libexec/docker:$extraPath" \
+            --prefix PATH : "$out/libexec/docker${extraPath:+:$extraPath}" \
             --prefix DOCKER_CLI_PLUGIN_DIRS : "${dockerCliPluginsDirs}"
         ''
         + lib.optionalString (!clientOnly) ''
