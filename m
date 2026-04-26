From: "borisiua" <borisiua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Sun, 26 Apr 2026 19:15:44 +0000
Message-ID: <474746.c4322799785@nixpkgs.nixlore.dev>
In-Reply-To: <474746@nixpkgs.nixlore.dev>
References: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746#issuecomment-4322799785
X-GitHub-Login: borisiua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sund3RRR thanks for reply!
Just tried the unstable version 4.8.14.5, still doesn't work for me. Previously tried 4.8.11.4 stable with the same behavior i am going to expand further, and tried 4.8.10.0 same too (but first had no connection button displayed, solved by removing amnezia client cache from home directory).
When i connect to my AmneziaWG2 self hosted server on aws India (the setup works for me with android/windows both v4.8.14.5 clients) - i get the "connected" button turning on. Then i am able to `ping 8.8.8.8` without problems. But whenever i try to curl anything or visit a site with a browser - no respond, after that ping stops working too.
My nixos installation is fresh, sorry i am a newbie to nixos, may miss some obvious things. Ai pointed to try different MTU settings, i tried a lot, also tried to turn off amnezia J settings, I1 setting to make something simple. Nothing helped.
Amnezia client log:
```
AmneziaVPN
QSystemTrayIcon::setVisible: No Icon set
Updated website URL: "https://amnezia.org"
Logger::setServiceLogsEnabled(): Logs transitioned to be  disabled
Started AmneziaVPN version 4.8.14.5 
NixOS 25.11 (Xantusia) (x86_64)
SSL backend: OpenSSL 3.6.1 27 Jan 2026
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'AmneziaVPN'")
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: App info not found for 'AmneziaVPN'")
ServerController::Run script
sudo docker exec -i amnezia-awg mkdir -p  "$(dirname /opt/amnezia/f4155DZmMdO6UCzA.sh)"
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker cp /tmp/bGiMNAiXFtVggisk.tmp amnezia-awg://opt/amnezia/f4155DZmMdO6UCzA.sh
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo shred -u /tmp/bGiMNAiXFtVggisk.tmp
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg bash /opt/amnezia/f4155DZmMdO6UCzA.sh 
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg rm /opt/amnezia/f4155DZmMdO6UCzA.sh 
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg sh -c "xxd -p '/opt/amnezia/awg/wireguard_server_public_key.key'"
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg sh -c "xxd -p '/opt/amnezia/awg/wireguard_psk.key'"
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg mkdir -p  "$(dirname /opt/amnezia/awg/wg0.conf)"
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker cp /tmp/gOnlSeJmjEtlqAfs.tmp amnezia-awg://tmp/gOnlSeJmjEtlqAfs.tmp
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg sh -c "cat /tmp/gOnlSeJmjEtlqAfs.tmp >> /opt/amnezia/awg/wg0.conf"
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo shred -u /tmp/gOnlSeJmjEtlqAfs.tmp
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg bash -c 'wg syncconf wg0 <(wg-quick strip /opt/amnezia/awg/wg0.conf)'
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg sh -c "xxd -p '/opt/amnezia/awg/clientsTable'"
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg bash -c 'wg show all'
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker exec -i amnezia-awg mkdir -p  "$(dirname /opt/amnezia/awg/clientsTable)"
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo docker cp /tmp/QbE4YLjOHGeFHyUx.tmp amnezia-awg://opt/amnezia/awg/clientsTable
SSH chanel opened
ServerController::runScript finished

ServerController::Run script
sudo shred -u /tmp/QbE4YLjOHGeFHyUx.tmp
SSH chanel opened
ServerController::runScript finished

VpnConfigurator::getDnsForConfig "172.29.172.254" "1.0.0.1"
"Trying to connect to VPN, server index is 0, container is amnezia-awg, route mode is" Settings::VpnOnlyForwardSites
"Site split tunneling is disabled, route mode is 0"
"App split tunneling is disabled, route mode is 0"
[2026-04-26 18:21:09.176Z] [DEBUG] Amnezia LocalSocketController : Initializing
[2026-04-26 18:21:09.176Z] [DEBUG] Amnezia LocalSocketController : Connecting to: /var/run/amneziavpn/daemon.socket
[2026-04-26 18:21:09.176Z] [DEBUG] Amnezia LocalSocketController : Daemon connected
[2026-04-26 18:21:09.176Z] [DEBUG] Amnezia LocalSocketController : Check status
[2026-04-26 18:21:09.178Z] [DEBUG] Amnezia LocalSocketController : Reading
[2026-04-26 18:21:09.178Z] [DEBUG] Amnezia LocalSocketController : Parse command: status
[2026-04-26 18:21:09.477Z] [DEBUG] Amnezia LocalSocketController : Reading
[2026-04-26 18:21:09.477Z] [DEBUG] Amnezia LocalSocketController : Parse command: connected
[2026-04-26 18:21:09.477Z] [DEBUG] Amnezia LocalSocketController : Handshake completed with: UD77pSRIsq3eJRp+VrDXaoBe4mlfEKEfT3N9ZsUPuQg=
[2026-04-26 18:21:09.477Z] [DEBUG] Amnezia LocalSocketController : Check status
VpnProtocol::setConnectionState "Connected"
Connection state: 'Connected'
VpnConnection::onConnectionStateChanged: Successfully flushed DNS
[2026-04-26 18:21:09.533Z] [DEBUG] Amnezia LocalSocketController : Reading
[2026-04-26 18:21:09.533Z] [DEBUG] Amnezia LocalSocketController : Parse command: status

[2026-04-26 18:30:00.759Z] [DEBUG] Amnezia LocalSocketController : Deactivating
VpnProtocol::setConnectionState "Disconnected"
Connection state: 'Disconnected'
[2026-04-26 18:30:00.816Z] [DEBUG] Amnezia LocalSocketController : Reading
[2026-04-26 18:30:00.818Z] [DEBUG] Amnezia LocalSocketController : Parse command: disconnected
VpnProtocol::setConnectionState "Disconnected"
VpnConnection::onConnectionStateChanged: Successfully flushed DNS
VpnConnection::onConnectionStateChanged: Successfully cleared saved routes
[2026-04-26 18:30:00.866Z] [DEBUG] Amnezia LocalSocketController : Deactivating
VpnProtocol::setConnectionState "Disconnected"
```
ping behavior
```
[umain@air:~]$ ping 8.8.8.8
PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.
64 bytes from 8.8.8.8: icmp_seq=1 ttl=115 time=224 ms
64 bytes from 8.8.8.8: icmp_seq=2 ttl=115 time=232 ms
^C
--- 8.8.8.8 ping statistics ---
2 packets transmitted, 2 received, 0% packet loss, time 1002ms
rtt min/avg/max/mdev = 223.772/227.650/231.528/3.878 ms

[umain@air:~]$ curl 1.1.1.1
^C

[umain@air:~]$ ping 8.8.8.8
PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.
```
some dmesg
```
...(boot)
[   51.246110] fuse: init (API version 7.41)
[  164.710296] tun: Universal TUN/TAP device driver, 1.6
[  164.749463] amn0: entered promiscuous mode
[  164.749868] warning: `.AmneziaVPN-ser' uses wireless extensions which will stop working for Wi-Fi 7 hardware; use nl80211
[  536.317133] i915 0000:00:02.0: [drm] *ERROR* Atomic update failure on pipe A (start=32616 end=32617) time 3 us, min 1908, max 1919, scanline start 1920, end 1921
```
my setup info
```

[umain@air:~]$ cat /etc/os-release 
ANSI_COLOR="0;38;2;126;186;228"
BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
BUILD_ID="25.11.9840.a4bf06618f0b"
CPE_NAME="cpe:/o:nixos:nixos:25.11"
DEFAULT_HOSTNAME=nixos
DOCUMENTATION_URL="https://nixos.org/learn.html"
HOME_URL="https://nixos.org/"
ID=nixos
ID_LIKE=""
IMAGE_ID=""
IMAGE_VERSION=""
LOGO="nix-snowflake"
NAME=NixOS
PRETTY_NAME="NixOS 25.11 (Xantusia)"
SUPPORT_END="2026-06-30"
SUPPORT_URL="https://nixos.org/community.html"
VARIANT=""
VARIANT_ID=""
VENDOR_NAME=NixOS
VENDOR_URL="https://nixos.org/"
VERSION="25.11 (Xantusia)"
VERSION_CODENAME=xantusia
VERSION_ID="25.11"

[umain@air:~]$ uname -a
Linux air 6.12.83 #1-NixOS SMP PREEMPT_DYNAMIC Wed Apr 22 11:19:04 UTC 2026 x86_64 GNU/Linux

[umain@air:~]$ 
```
my nixos config
```
$ cat /etc/nixos/configuration.nix 
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

let
	unstable = import <unstable> {
		config.allowUnfree = true;
	};
in
{
  console = {
    font = "solar24x32.psfu.gz";
  };
  boot.kernelParams = [ "fbcon=rotate:1" ];
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.initrd.luks.devices."luks-17958ec1-abb0-4d95-9b7e-7e5b645123d1".device = "/dev/disk/by-uuid/17958ec1-abb0-4d95-9b7e-7e5b645123d1";
  networking.hostName = "air"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "ru";
    variant = "";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.umain = {
    isNormalUser = true;
    description = "umain";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    bubblewrap

  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
    git
    tmux
    #neovim  # installed with `programs.`

    # base
    curl
    wget
    unzip
    zip

    # sway with touch
    foot
    wvkbd
    nwg-drawer
    grim
    slurp
    chromium
    # mpv, gthumb, ...
  ];
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };
  programs.sway.enable = true;
  # programs.xwayland.enable = true;  # deprecated, not needed, already handled by `programs.sway.enable`
  programs.amnezia-vpn = {
	enable = true;
	package = unstable.amnezia-vpn;
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
```
and its diff to the default fresh nixos config (so we only added sway and amneziavpn. we added bubblewrap, but don't use it generally yet, only to launch chrome in disposal env. though tested with just baremetal chrome, and with curl as stated before)
```
--- a/configuration.nix
+++ b/configuration.nix
@@ -4,7 +4,16 @@
 
 { config, pkgs, ... }:
 
+let
+       unstable = import <unstable> {
+               config.allowUnfree = true;
+       };
+in
 {
+  console = {
+    font = "solar24x32.psfu.gz";
+  };
+  boot.kernelParams = [ "fbcon=rotate:1" ];
   imports =
     [ # Include the results of the hardware scan.
       ./hardware-configuration.nix
@@ -15,7 +24,7 @@
   boot.loader.efi.canTouchEfiVariables = true;
 
   boot.initrd.luks.devices."luks-17958ec1-abb0-4d95-9b7e-7e5b645123d1".device = "/dev/disk/by-uuid/17958ec1-abb0-4d95-9b7e-7e5b645123d1";
-  networking.hostName = "nixos"; # Define your hostname.
+  networking.hostName = "air"; # Define your hostname.
   # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
 
   # Configure network proxy if necessary
@@ -63,9 +72,39 @@
   # List packages installed in system profile. To search, run:
   # $ nix search wget
   environment.systemPackages = with pkgs; [
+    bubblewrap
+
   #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
   #  wget
+    git
+    tmux
+    #neovim  # installed with `programs.`
+
+    # base
+    curl
+    wget
+    unzip
+    zip
+
+    # sway with touch
+    foot
+    wvkbd
+    nwg-drawer
+    grim
+    slurp
+    chromium
+    # mpv, gthumb, ...
   ];
+  programs.neovim = {
+    enable = true;
+    defaultEditor = true;
+  };
+  programs.sway.enable = true;
+  # programs.xwayland.enable = true;  # deprecated, not needed, already handled by `programs.sway.enable`
+  programs.amnezia-vpn = {
+       enable = true;
+       package = unstable.amnezia-vpn;
+  };
 
   # Some programs need SUID wrappers, can be configured further or are
   # started in user sessions.
(END)
```
though we also have networkmanager on (kept default). with AI help, i tried tweaks, all described in https://wiki.nixos.org/wiki/WireGuard , like:
```
{ config, pkgs, lib, ... }:{
  networking.firewall.checkReversePath = false; 
}
...
{ config, pkgs, lib, ... }:{
  networking.firewall = {
   # if packets are still dropped, they will show up in dmesg
   logReversePathDrops = true;
   # wireguard trips rpfilter up
   extraCommands = ''
     ip46tables -t mangle -I nixos-fw-rpfilter -p udp -m udp --sport 51820 -j RETURN
     ip46tables -t mangle -I nixos-fw-rpfilter -p udp -m udp --dport 51820 -j RETURN
   '';
   extraStopCommands = ''
     ip46tables -t mangle -D nixos-fw-rpfilter -p udp -m udp --sport 51820 -j RETURN || true
     ip46tables -t mangle -D nixos-fw-rpfilter -p udp -m udp --dport 51820 -j RETURN || true
   '';
  };
}
```
but no luck.
and finally our amnezia config. i have read there might be linux related issues with advanced configurations. and we actually applied some "tweaks" long ago when we set the server up. tweaks like different I1 value. but our config works well with other clients, and i see few messages from people in this thread, in github.com/amnezia-vpn/amnezia-client/issues/676 , in reddit - saying that at this moment they also cannot connect their self hosted servers with nixos client, and they suggest using awg-quick. i tried it, but didn't work for me too: either the same behavior (first ping ok, then fails curl and fails ping), either no routing to vpn and rather reach directly (with simplified by ai configs to overcome "complex amnezia wg params that are not well supported" as it says).
so the config that works for me in android/windows, but doesn't work in nixos:
```
[Interface]
Address = 10.8.1.5/32
DNS = 172.29.172.254, 1.0.0.1
PrivateKey = ...
Jc = 5
Jmin = 10
Jmax = 50
S1 = 149
S2 = 78
S3 = 16
S4 = 24
H1 = 100000-200000
H2 = 300000-400000
H3 = 500000-600000
H4 = 700000-800000
I1 = <b 0xc70000000108ce1bf31eec7d93360000449e227e4596ed7f75c4d35ce31880b4133107c822c6355b51f0d7c1bba96d5c210a48aca01885fed0871cfc37d59137d73b506dc013bb4a13c060ca5b04b7ae215af71e37d6e8ff1db235f9fe0c25cb8b492471054a7c8d0d6077d430d07f6e87a8699287f6e69f54263c7334a8e144a29851429bf2e350e519445172d36953e96085110ce1fb641e5efad42c0feb4711ece959b72cc4d6f3c1e83251adb572b921534f6ac4b10927167f41fe50040a75acef62f45bded67c0b45b9d655ce374589cad6f568b8475b2e8921ff98628f86ff2eb5bcce6f3ddb7dc89e37c5b5e78ddc8d93a58896e530b5f9f1448ab3b7a1d1f24a63bf981634f6183a21af310ffa52e9ddf5521561760288669de01a5f2f1a4f922e68d0592026bbe4329b654d4f5d6ace4f6a23b8560b720a5350691c0037b10acfac9726add44e7d3e880ee6f3b0d6429ff33655c297fee786bb5ac032e48d2062cd45e305e6d8d8b82bfbf0fdbc5ec09943d1ad02b0b5868ac4b24bb10255196be883562c35a713002014016b8cc5224768b3d330016cf8ed9300fe6bf39b4b19b3667cddc6e7c7ebe4437a58862606a2a66bd4184b09ab9d2cd3d3faed4d2ab71dd821422a9540c4c5fa2a9b2e6693d411a22854a8e541ed930796521f03a54254074bc4c5bca152a1723260e7d70a24d49720acc544b41359cfc252385bda7de7d05878ac0ea0343c77715e145160e6562161dfe2024846dfda3ce99068817a2418e66e4f37dea40a21251c8a034f83145071d93baadf050ca0f95dc9ce2338fb082d64fbc8faba905cec66e65c0e1f9b003c32c943381282d4ab09bef9b6813ff3ff5118623d2617867e25f0601df583c3ac51bc6303f79e68d8f8de4b8363ec9c7728b3ec5fcd5274edfca2a42f2727aa223c557afb33f5bea4f64aeb252c0150ed734d4d8eccb257824e8e090f65029a3a042a51e5cc8767408ae07d55da8507e4d009ae72c47ddb138df3cab6cc023df2532f88fb5a4c4bd917fafde0f3134be09231c389c70bc55cb95a779615e8e0a76a2b4d943aabfde0e394c985c0cb0376930f92c5b6998ef49ff4a13652b787503f55c4e3d8eebd6e1bc6db3a6d405d8405bd7a8db7cefc64d16e0d105a468f3d33d29e5744a24c4ac43ce0eb1bf6b559aed520b91108cda2de6e2c4f14bc4f4dc58712580e07d217c8cca1aaf7ac04bab3e7b1008b966f1ed4fba3fd93a0a9d3a27127e7aa587fbcc60d548300146bdc126982a58ff5342fc41a43f83a3d2722a26645bc961894e339b953e78ab395ff2fb854247ad06d446cc2944a1aefb90573115dc198f5c1efbc22bc6d7a74e41e666a643d5f85f57fde81b87ceff95353d22ae8bab11684180dd142642894d8dc34e402f802c2fd4a73508ca99124e428d67437c871dd96e506ffc39c0fc401f666b437adca41fd563cbcfd0fa22fbbf8112979c4e677fb533d981745cceed0fe96da6cc0593c430bbb71bcbf924f70b4547b0bb4d41c94a09a9ef1147935a5c75bb2f721fbd24ea6a9f5c9331187490ffa6d4e34e6bb30c2c54a0344724f01088fb2751a486f425362741664efb287bce66c4a544c96fa8b124d3c6b9eaca170c0b530799a6e878a57f402eb0016cf2689d55c76b2a91285e2273763f3afc5bc9398273f5338a06d>
I2 =
I3 =
I4 =
I5 =

[Peer]
PublicKey = ...
PresharedKey = ...
AllowedIPs = 0.0.0.0/0, ::/0
Endpoint = 65.0.3.206:41108
PersistentKeepalive = 25
```
(i tried to add `MTU = 1280`, and different values like 1400, 1480, etc. tried change DNS to 1.1.1.1 and 8.8.8.8. tried removing empty I2... nothing helped. I also read somewhere to try replace 0.0.0.0/0 with 0.0.0.0/1, haven't tried yet, but not really promising. also tried to set J values to 0. and I1 to 123, but the I1 to 123 also made my other clients with even synced configuration to stop working, guess because of dpi). i tried to load this config both with `vpn...` key and a conf file.
also interesting, when i open gui client and navigate the config values, i see:
```
MTU
1376

Jc
5

Jmin
10

Jmax
50

(everything else, like I1, is empty)
```
and server config:
```
10.8.1.0

42610

5

10

50

98

128

730702321

2143309165

2078816295

1034416328

(everything else is empty, again with I1)
```
so when i "share" i get:. actually it failed to share, infinite spinning. no response to Esc, so restarted the app.
Also it sees it as "AmneziaWG Legacy". tried to set to just "AmneziaWG" and share again, spinned a while, and frozen. under the "Share VPN Access - Connection" tab.
so now i am going to try to manually set all my configuration values in gui. then i am going to start a fresh vps, and set it up from this nixos client by ssh.
