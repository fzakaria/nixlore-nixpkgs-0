From: "Kan-Ru Chen" <kanru@kanru.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: ensure gnome can find gdm gsettings schema
Date: Thu, 01 Oct 2026 04:01:47 +0000
Message-ID: <568876.patch.b4f8c458bb2d@nixpkgs.nixlore.dev>
In-Reply-To: <568876@nixpkgs.nixlore.dev>
References: <568876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568876/commits/b4f8c458bb2d8d1705f150d1035d786e2299f9a1
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/gdm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 3f8501f1ece5..ebc1e45a230b 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -380,6 +380,9 @@ in
 
     environment.etc."gdm/Xsession".source = config.services.displayManager.sessionData.wrapper;
 
+    # GDM gsettings schema is required for the fingerprint settings panel
+    services.desktopManager.gnome.sessionPath = lib.mkIf config.services.fprintd.enable [ pkgs.gdm ];
+
     # GDM LFS PAM modules, adapted somehow to NixOS
     security.pam.services = {
       gdm-launch-environment = {
