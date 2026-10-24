From: "Faeiz Mahrus" <faeizmahrus@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/fontconfig: document environment.etc path-slicing isolation
Date: Sat, 24 Oct 2026 19:25:55 +0000
Message-ID: <578451.patch.eecdea27a1e2@nixpkgs.nixlore.dev>
In-Reply-To: <578451@nixpkgs.nixlore.dev>
References: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451/commits/eecdea27a1e2bd6fa701a6a0f67a569a5d1b631e
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity <antigravity@google.com>
---
 nixos/modules/config/fonts/fontconfig.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
index 547946fb9481..1757d28a5c33 100644
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -670,6 +670,8 @@ in
     (lib.mkIf cfg.enable {
       # Include font packages so fontconfig rules installed in $out/etc/fonts/conf.d
       # (e.g. Noto, Corefonts, Carlito, Lohit) are discovered and linked into /etc/fonts/conf.d.
+      # Note: environment.etc.fonts.source explicitly links only the ${fontconfigEtc}/etc/fonts/ subfolder,
+      # so font binary files ($out/share/fonts) and documentation are safely ignored and not exposed to /etc.
       fonts.fontconfig.confPackages = [ confPkg ] ++ config.fonts.packages;
     })
   ];
