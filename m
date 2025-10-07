From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] terraform-providers: drop outdated aliases and overrides
Date: Tue, 07 Oct 2025 17:43:38 +0000
Message-ID: <449581.patch.5c96cc7a1595@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/5c96cc7a15956eea8ccd0a67f72756c480d6a78a
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/default.nix   | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index a861f464e45b..505366734d04 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildGoModule,
-  buildGo125Module,
   fetchFromGitHub,
   fetchFromGitLab,
   callPackage,
@@ -103,15 +102,11 @@ let
       mkProviderFetcher = fetchFromGitLab;
       owner = "gitlab-org";
     };
-    # actions update always fails but can't reproduce the failure.
-    heroku = automated-providers.heroku.override { spdx = "MPL-2.0"; };
     # mkisofs needed to create ISOs holding cloud-init data and wrapped to terraform via deecb4c1aab780047d79978c636eeb879dd68630
     libvirt = automated-providers.libvirt.overrideAttrs (_: {
       propagatedBuildInputs = [ cdrtools ];
     });
     minio = automated-providers.minio.override { spdx = "AGPL-3.0-only"; };
-    # requires go >= 1.25.0
-    talos = automated-providers.talos.override { mkProviderGoModule = buildGo125Module; };
   };
 
   # Put all the providers we not longer support in this list.
@@ -121,9 +116,7 @@ let
         name: date: throw "the ${name} terraform provider has been archived by upstream on ${date}";
       removed = name: date: throw "the ${name} terraform provider removed from nixpkgs on ${date}";
     in
-    lib.optionalAttrs config.allowAliases {
-      fly = archived "fly" "2023/10";
-    };
+    lib.optionalAttrs config.allowAliases { };
 
   # excluding aliases, used by terraform-full
   actualProviders = automated-providers // special-providers;
