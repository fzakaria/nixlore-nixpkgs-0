From: "FlameFlag" <git@ps1.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] discord: clarify updater layout comments
Date: Thu, 14 May 2026 01:33:09 +0000
Message-ID: <519974.patch.ed0daffeeba5@nixpkgs.nixlore.dev>
In-Reply-To: <519974@nixpkgs.nixlore.dev>
References: <519974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519974/commits/ed0daffeeba5e4cbd06084bf3ce9c3fc878eeace
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/linux.nix           | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 1d070f62a5f5..2253d4c0e0d7 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -149,7 +149,9 @@ let
   );
 
   # Symlink native modules from the nix store into the user config dir
-  # where Discord's JS moduleUpdater expects them.
+  # where Discord's legacy JS moduleUpdater expects them. Distro-layout
+  # hosts can still use this path when SKIP_HOST_UPDATE disables the
+  # official native updater.
   stageModules = writeShellScript "discord-stage-modules" ''
     store_modules="$1"
     config_dir="''${DISCORD_USER_DATA_DIR:-''${XDG_CONFIG_HOME:-$HOME/.config}}/${lib.toLower binaryName}"
