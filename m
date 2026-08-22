From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/vellum: warn on `programs.vellum` usage
Date: Sat, 22 Aug 2026 15:31:02 +0000
Message-ID: <555427.patch.21cf44dc0cbc@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/21cf44dc0cbc67b1110929a0224fc32853f8bef5
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/vellum.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
index 8d3d5dcb4358..0f4b418fffa9 100644
--- a/nixos/modules/services/wayland/vellum.nix
+++ b/nixos/modules/services/wayland/vellum.nix
@@ -19,6 +19,8 @@ let
   toml = pkgs.formats.toml { };
 in
 {
+  imports = [ (lib.mkRenamedOptionModule [ "programs" "vellum" ] [ "services" "vellum" ]) ];
+
   options.services.vellum = {
     enable = mkEnableOption "vellum, a live screen annotation overlay for Wayland";
 
