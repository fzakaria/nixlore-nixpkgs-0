From: "Jonathan A. Sternberg" <jonathan.sternberg@docker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: add extraCliPlugins to package definition
Date: Fri, 31 Jul 2026 17:32:53 +0000
Message-ID: <547843.patch.082ec54623e9@nixpkgs.nixlore.dev>
In-Reply-To: <547843@nixpkgs.nixlore.dev>
References: <547843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547843/commits/082ec54623e9351eeb7f066d5a82292f24525aac
X-GitHub-Login: jsternberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an `extraCliPlugins` option to the package definition to include
additional arbitrary docker plugins. This allows injecting plugins that
aren't included by default in the package definition to be usable by the
CLI without changing the full package definition which allows overrides
to include extra packages that aren't included in nixpkgs.
---
 pkgs/applications/virtualization/docker/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 7da9fdfbf704..8a2d5e2970cc 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -38,6 +38,7 @@ let
       docker-compose,
       docker-sbom,
       docker-init,
+      extraCliPlugins ? [ ],
       iptables,
       nftables,
       e2fsprogs,
@@ -261,7 +262,8 @@ let
         lib.optionals buildxSupport [ docker-buildx ]
         ++ lib.optionals composeSupport [ docker-compose ]
         ++ lib.optionals sbomSupport [ docker-sbom ]
-        ++ lib.optionals initSupport [ docker-init ];
+        ++ lib.optionals initSupport [ docker-init ]
+        ++ extraCliPlugins;
 
       dockerCliPluginsDirs = lib.strings.concatStringsSep ":" (
         map (p: "${p}/libexec/docker/cli-plugins") plugins
