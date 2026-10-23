From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nordvpn: follow the doc style guide
Date: Fri, 23 Oct 2026 05:41:53 +0000
Message-ID: <577673.patch.7e1487c4fadf@nixpkgs.nixlore.dev>
In-Reply-To: <577673@nixpkgs.nixlore.dev>
References: <577673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577673/commits/7e1487c4fadfd014332d74ffff1a191987a34a3f
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- lead with the minimal example, explain after the code
- cut meta-commentary, filler adjectives and hedges
- use imperative mood for the user and group section
- spell killswitch as the CLI does
- keep prose within 80 columns
- use `protocol` instead of `technology`

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/nordvpn.md | 30 ++++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
index 2abea463e861..7a7c4b46206a 100644
--- a/nixos/modules/services/networking/nordvpn.md
+++ b/nixos/modules/services/networking/nordvpn.md
@@ -4,11 +4,6 @@
 
 *Upstream documentation:* <https://github.com/NordSecurity/nordvpn-linux>
 
-NordVPN offers a paid virtual private network (VPN) service.
-The service operates as closed-source,
-but the Linux client uses open-source code licensed under GPLv3.
-A minimal configuration in NixOS appears as follows:
-
 ```nix
 {
   services.nordvpn.enable = true;
@@ -16,9 +11,14 @@ A minimal configuration in NixOS appears as follows:
 }
 ```
 
-NordVPN includes a `kill-switch` feature that blocks all packets not associated with the VPN connection.
+NordVPN offers a paid virtual private network (VPN) service.
+The service operates as closed-source,
+but the Linux client uses open-source code licensed under GPLv3.
+
+NordVPN includes a `killswitch` feature,
+which blocks all packets not associated with the VPN connection.
 
-If you prefer to use your own user and group, you can do so using
+To use your own user and group:
 
 ```nix
 {
@@ -28,7 +28,7 @@ If you prefer to use your own user and group, you can do so using
 ```
 
 Otherwise, the service creates a `nordvpn` user and group,
-in which case you should add your user to the `nordvpn` group.
+in which case add your user to the `nordvpn` group.
 
 ```nix
 {
@@ -42,30 +42,30 @@ in which case you should add your user to the `nordvpn` group.
 }
 ```
 
-NordVPN provides several useful CLI commands, including:
+NordVPN provides several CLI commands, including:
 
 ```bash
 nordvpn login  # Log in using an OAuth URL
-nordvpn login --token <token>  # Log in with a token obtained from your NordVPN account
+nordvpn login --token <token>  # Log in with a token from your account
 nordvpn c  # Connect to the VPN
 nordvpn c ie  # Connect to a NordVPN server in Ireland
 nordvpn d  # Disconnect from the VPN
-nordvpn set technology openvpn  # Switch to OpenVPN technology
-nordvpn c  # Reconnect after changing technology
+nordvpn set protocol openvpn_tcp  # Switch to OpenVPN protocol
+nordvpn c  # Reconnect after changing protocol
 ```
 
-Additionally, if you prefer to use the friendly GUI,
+Additionally, if you prefer to use the GUI,
 
 ```bash
 nordvpn-gui
 ```
 
-Some notes on where the NixOS nordvpn service differs from upstream:
+The NixOS nordvpn service includes the following security improvements:
 
 - `nordvpnd` runs as an unprivileged user
 - `norduserd` spawns as a user service
 - `nordvpnd`'s systemd unit applies additional sandboxing,
 further minimizing its blast radius
 
-**Disclaimer:** NixOS currently does not support meshnet.
+**Disclaimer:** NixOS does not support meshnet.
 Contributions welcome!
