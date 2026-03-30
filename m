From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gamemode: remove wantedBy directive
Date: Mon, 30 Mar 2026 00:48:08 +0000
Message-ID: <504849.patch.0e8ad2db2f87@nixpkgs.nixlore.dev>
In-Reply-To: <504849@nixpkgs.nixlore.dev>
References: <504849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504849/commits/0e8ad2db2f87cd88d974606f977d07ff2a70b19b
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service will automatically get activated through dbus when needed.

There's no need to start the service before it's used.
---
 nixos/modules/programs/gamemode.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
index 00ccfc076cef..f2aca3ebee87 100644
--- a/nixos/modules/programs/gamemode.nix
+++ b/nixos/modules/programs/gamemode.nix
@@ -72,10 +72,6 @@ in
     systemd = {
       packages = [ pkgs.gamemode ];
       user.services.gamemoded = {
-        # The upstream service already defines this, but doesn't get applied.
-        # See https://github.com/NixOS/nixpkgs/issues/81138
-        wantedBy = [ "default.target" ];
-
         # Use pkexec from the security wrappers to allow users to
         # run libexec/cpugovctl & libexec/gpuclockctl as root with
         # the the actions defined in share/polkit-1/actions.
