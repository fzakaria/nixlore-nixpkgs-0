From: "Kenny MacDermid" <kenny@macdermid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: Fix user/group on cli wrapper
Date: Wed, 28 Oct 2026 21:35:27 +0000
Message-ID: <580242.patch.de1b8b5f32e7@nixpkgs.nixlore.dev>
In-Reply-To: <580242@nixpkgs.nixlore.dev>
References: <580242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580242/commits/de1b8b5f32e7404cda204f2ef2a27d8be1e977c4
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 9ecdb0bfe770..90140e1ad274 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -185,8 +185,8 @@ in
           --collect \
           --working-directory=${WorkingDirectory} \
           ${optionalString (cfg.environmentFile != null) "-p EnvironmentFile=${cfg.environmentFile}"} \
-          -p Group=${cfg.user} \
-          -p User=${cfg.group} \
+          -p User=${cfg.user} \
+          -p Group=${cfg.group} \
           -u navidrome-admin.service \
           -- \
           ${lib.getExe cfg.package} --configfile ${settingsFile} "$@"
