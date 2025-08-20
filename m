From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] service/portable: Add meta placeholder
Date: Wed, 20 Aug 2025 16:39:56 +0000
Message-ID: <435318.patch.acd46fae6ee3@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/acd46fae6ee331d36331c393e958f17c8dcd65df
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the evaluation of modules such as those tested by
nix-build -A nixosTests.php.fpm-modular

... ahead of the proper fix that factors meta.maintainers out of
NixOS.
---
 nixos/modules/system/service/portable/service.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
index b62b23e09a67..78c516e34e28 100644
--- a/nixos/modules/system/service/portable/service.nix
+++ b/nixos/modules/system/service/portable/service.nix
@@ -44,5 +44,9 @@ in
         '';
       };
     };
+    # TODO: use https://github.com/NixOS/nixpkgs/pull/431450
+    meta = lib.mkOption {
+      description = "The maintainers of this module. This is currently a placeholder option whose value may not evaluate to anything useful until https://github.com/NixOS/nixpkgs/pull/431450 is available and used here.";
+    };
   };
 }
