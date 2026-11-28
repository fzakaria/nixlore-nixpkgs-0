From: "Konrad Fronsdal" <konrad@fronsdal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dwl: add XDG_CURRENT_DESKTOP to wrapper script
Date: Sat, 28 Nov 2026 14:02:57 +0000
Message-ID: <594579.patch.b677d43d15d6@nixpkgs.nixlore.dev>
In-Reply-To: <594579@nixpkgs.nixlore.dev>
References: <594579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594579/commits/b677d43d15d6c178f76ebd6123bc13b869fbfbe8
X-GitHub-Login: KonradFronsdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/dwl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index 85d32b6aa3d0..c2dc646a1f2c 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -64,7 +64,7 @@ in
         # Start dwl, then set up the systemd user environment once dwl
         # has actually set WAYLAND_DISPLAY (see dwl(1) -s), instead of
         # importing it before dwl exists.
-        exec ${lib.getExe cfg.package} -s "systemctl --user import-environment DISPLAY WAYLAND_DISPLAY; systemctl --user start dwl-session.target"
+        exec ${lib.getExe cfg.package} -s "systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP; systemctl --user start dwl-session.target"
       '';
       mode = "0755"; # Make it executable
     };
