From: "Faeiz Mahrus" <faeizmahrus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] noto-fonts, nixos/fontconfig: add comments documenting fontconfig discovery
Date: Sat, 24 Oct 2026 19:25:54 +0000
Message-ID: <578451.patch.f0b0f1efda42@nixpkgs.nixlore.dev>
In-Reply-To: <578451@nixpkgs.nixlore.dev>
References: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451/commits/f0b0f1efda4271830d4cf4082627400103c0c895
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity <antigravity@google.com>
---
 nixos/modules/config/fonts/fontconfig.nix | 2 ++
 pkgs/by-name/no/noto-fonts/package.nix    | 1 +
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index f3a05b67528e..547946fb9481 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -668,6 +668,8 @@ in
       '';
     })
     (lib.mkIf cfg.enable {
+      # Include font packages so fontconfig rules installed in $out/etc/fonts/conf.d
+      # (e.g. Noto, Corefonts, Carlito, Lohit) are discovered and linked into /etc/fonts/conf.d.
       fonts.fontconfig.confPackages = [ confPkg ] ++ config.fonts.packages;
     })
   ];
diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index 9d3fdc6f4624..10daa5431a3d 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -77,6 +77,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
             install -m444 -Dt $out_font fonts/"$variant"/unhinted/ttf/*.ttf
           fi
         done
+        # Install only the fontconfig rules matching the requested font variants
         ${lib.concatMapStringsSep "\n" (
           variant:
           let
