From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tor: use systemd cache directory
Date: Sat, 27 Dec 2025 19:15:25 +0000
Message-ID: <474615.patch.1b689fe57e80@nixpkgs.nixlore.dev>
In-Reply-To: <474615@nixpkgs.nixlore.dev>
References: <474615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474615/commits/1b689fe57e80ec99c3853f0eccdd6a102806466c
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes default cache directory from `/var/lib/tor` to `/var/cache/tor`.

Reference:

  - https://2019.www.torproject.org/docs/tor-manual.html.en#CacheDirectory
  - https://www.freedesktop.org/software/systemd/man/258/systemd.exec.html#RuntimeDirectory=
---
 nixos/modules/services/security/tor.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 1c2cc65862e6..a13f5719f6f1 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -873,7 +873,9 @@ in
           options.BridgeRelay = optionBool "BridgeRelay" // {
             default = false;
           };
-          options.CacheDirectory = optionPath "CacheDirectory";
+          options.CacheDirectory = optionPath "CacheDirectory" // {
+            default = "/var/cache/tor";
+          };
           options.CacheDirectoryGroupReadable = optionBool "CacheDirectoryGroupReadable"; # default is null and like "auto"
           options.CellStatistics = optionBool "CellStatistics";
           options.ClientAutoIPv6ORPort = optionBool "ClientAutoIPv6ORPort";
@@ -1392,6 +1394,8 @@ in
         TimeoutSec = cfg.settings.ShutdownWaitLength + 30; # Wait a bit longer than ShutdownWaitLength before actually timing out
         Restart = "on-failure";
         LimitNOFILE = 32768;
+        CacheDirectory = lib.mkIf (cfg.settings.CacheDirectory == "/var/cache/tor") "tor";
+        CacheDirectoryMode = "0700";
         RuntimeDirectory = [
           # g+x allows access to the control socket
           "tor"
