From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] nginxShibboleth: remove
Date: Mon, 19 Oct 2026 16:44:37 +0000
Message-ID: <576042.patch.d1418054b0a5@nixpkgs.nixlore.dev>
In-Reply-To: <576042@nixpkgs.nixlore.dev>
References: <576042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576042/commits/d1418054b0a5549d9c3abb13f7b217c6e24556e4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes no sense to have packages exposed for some modules. Let alone
generating VM-tests for an arbitrary amount of module combinations.
---
 nixos/tests/nginx-variants.nix  | 1 -
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 9 ---------
 3 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/tests/nginx-variants.nix b/nixos/tests/nginx-variants.nix
index 9511f6612b10..cd32130b76be 100644
--- a/nixos/tests/nginx-variants.nix
+++ b/nixos/tests/nginx-variants.nix
@@ -27,7 +27,6 @@ builtins.listToAttrs (
       "angie"
       "nginxStable"
       "nginxMainline"
-      "nginxShibboleth"
       "openresty"
     ]
 )
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1129652f47bb..1383d85bfce5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1894,6 +1894,7 @@ mapAliases {
   nextcloud32Packages = throw "Nextcloud 32 is EOL!"; # Added 2026-09-19
   nfstrace = throw "nfstrace has been removed, as it was broken"; # Added 2025-08-25
   nginxQuic = throw "'nginxQuic' has been removed. QUIC support is now available in the default nginx builds.";
+  nginxShibboleth = throw "'nginxShibboleth' was removed. Add the shibboleth module yourself via services.nginx.modules."; # Added 2026-10-19
   ngn-k = throw "'ngn-k' doesn't build with glibc 2.44 and upstream claims that the implementation is no longer supported"; # Added 2026-09-03
   ngrid = throw "'ngrid' has been removed as it has been unmaintained upstream and broken"; # Added 2025-11-15
   nhentai = warnAlias "'nhentai' has been renamed to 'doujinshi-dl'" pkgs.doujinshi-dl; # Added 2026-08-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95a65b32c145..20cb59028e30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7296,15 +7296,6 @@ with pkgs;
     )
   );
 
-  # We should move to dynamic modules and create a nginxFull package with all modules
-  nginxShibboleth = nginxStable.override {
-    modules = [
-      nginxModules.rtmp
-      nginxModules.moreheaders
-      nginxModules.shibboleth
-    ];
-  };
-
   nsdiff = perlPackages.nsdiff;
 
   opencloud-production = callPackage ../by-name/op/opencloud/production.nix { };
