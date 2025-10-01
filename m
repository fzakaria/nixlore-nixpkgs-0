From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tools: remove deprecated accessors for pkgs.nixos-option and pkgs.nixos-enter
Date: Wed, 01 Oct 2025 15:49:12 +0000
Message-ID: <447768.patch.4b4987c5c29d@nixpkgs.nixlore.dev>
In-Reply-To: <447768@nixpkgs.nixlore.dev>
References: <447768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447768/commits/4b4987c5c29d0c26ca629208ee4ddd95f6206b89
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These warnings were added in 5dcbab6. It has been a full year since they were added -- time to remove them.
---
 nixos/modules/installer/tools/tools.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index aa3aaed54cea..bf8a27419ae2 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -341,8 +341,6 @@ in
     system.build = {
       inherit nixos-generate-config nixos-install;
       nixos-rebuild = if config.system.rebuild.enableNg then nixos-rebuild-ng else nixos-rebuild;
-      nixos-option = lib.warn "Accessing nixos-option through `config.system.build` is deprecated, use `pkgs.nixos-option` instead." pkgs.nixos-option;
-      nixos-enter = lib.warn "Accessing nixos-enter through `config.system.build` is deprecated, use `pkgs.nixos-enter` instead." pkgs.nixos-enter;
     };
   };
 }
