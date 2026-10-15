From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vellum: fix missing attribute on empty settings
Date: Thu, 15 Oct 2026 23:17:56 +0000
Message-ID: <574642.patch.f60728a1f1ea@nixpkgs.nixlore.dev>
In-Reply-To: <574642@nixpkgs.nixlore.dev>
References: <574642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574642/commits/f60728a1f1eaf23326f423d02d0971a291d631a7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/vellum.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
index 5c38c3183a33..f44c9d7f6f63 100644
--- a/nixos/modules/services/wayland/vellum.nix
+++ b/nixos/modules/services/wayland/vellum.nix
@@ -64,7 +64,9 @@ in
       after = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
       wantedBy = [ "graphical-session.target" ];
-      restartTriggers = [ config.environment.etc."xdg/vellum/config.toml".source ];
+      restartTriggers = lib.optionals (cfg.settings != { }) [
+        config.environment.etc."xdg/vellum/config.toml".source
+      ];
       serviceConfig = {
         ExecStart = getExe cfg.package;
         Type = "exec";
