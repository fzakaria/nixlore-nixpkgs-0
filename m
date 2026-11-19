From: "DOCtorActoAntohich" <doctoractoantohich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: fix empty plugins dir prefix
Date: Thu, 19 Nov 2026 10:49:03 +0000
Message-ID: <590344.patch.3d5a996cbd97@nixpkgs.nixlore.dev>
In-Reply-To: <590344@nixpkgs.nixlore.dev>
References: <590344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590344/commits/3d5a996cbd97f0a31379f0462cd76fa24489679a
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index b7f22dcac4a4..daba2e810390 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -355,8 +355,10 @@ let
         + ''
 
           makeWrapper $out/libexec/docker/docker $out/bin/docker \
-            --prefix PATH : "$out/libexec/docker" \
-            --prefix DOCKER_CLI_PLUGIN_DIRS : "${dockerCliPluginsDirs}"
+            ${lib.optionalString (
+              dockerCliPluginsDirs != ""
+            ) ''--prefix DOCKER_CLI_PLUGIN_DIRS : ${dockerCliPluginsDirs} \''}
+            --prefix PATH : "$out/libexec/docker"
         ''
         + lib.optionalString (!clientOnly) ''
           # symlink docker daemon to docker cli derivation
