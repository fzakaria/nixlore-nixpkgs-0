From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Minor fix
Date: Thu, 19 Feb 2026 04:24:38 +0000
Message-ID: <491971.patch.63d1de880574@nixpkgs.nixlore.dev>
In-Reply-To: <491971@nixpkgs.nixlore.dev>
References: <491971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491971/commits/63d1de8805743084f29bded4625c70cd206ee1d3
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gtk-nocsd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/gtk-nocsd.nix b/nixos/modules/programs/gtk-nocsd.nix
index 5b8f762267b8..700f41c16b41 100644
--- a/nixos/modules/programs/gtk-nocsd.nix
+++ b/nixos/modules/programs/gtk-nocsd.nix
@@ -14,9 +14,9 @@ options.programs.gtk-nocsd = {
 config = lib.mkIf config.programs.gtk-nocsd.enable {
 environment.sessionVariables = {
     GTK_CSD = "0";
-    LD_PRELOAD = "${gtk-nocsd}/lib/libgtk-nocsd.so.0";
+    LD_PRELOAD = "${pkgs.gtk-nocsd}/lib/libgtk-nocsd.so.0";
   };
-environment.systemPackages with pkgs = [ gtk-nocsd ];
+environment.systemPackages = [ pkgs.gtk-nocsd ];
 };
 meta.maintainers = with lib.maintainers; [ mr-banana-egg ];
 }
