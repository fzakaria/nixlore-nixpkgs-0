From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/openthread-border-router: drop --verbose flag
Date: Sun, 29 Nov 2026 14:45:33 +0000
Message-ID: <595064.patch.bc45c3f08ac2@nixpkgs.nixlore.dev>
In-Reply-To: <595064@nixpkgs.nixlore.dev>
References: <595064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595064/commits/bc45c3f08ac2fe7db50d482f190beba0b8216e87
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all --verbose does is duplicating the syslog logs into stderr, which
makes every log message appear twice in the journal, once via syslog
output (at the correct level), and once at info level (regardless of the
underlying event's level.)
---
 .../services/home-automation/openthread-border-router.nix    | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 9e2fec915ae0..f3e4d54b6a2b 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -224,10 +224,7 @@ in
           Group = "otbr";
           ExecStart = lib.concatStringsSep " " (
             lib.concatLists [
-              [
-                (lib.getExe' cfg.package "otbr-agent")
-                "--verbose"
-              ]
+              [ (lib.getExe' cfg.package "otbr-agent") ]
               (map (iface: "--backbone-ifname ${utils.escapeSystemdExecArg iface}") cfg.backboneInterfaces)
               [
                 "--thread-ifname ${utils.escapeSystemdExecArg cfg.interfaceName}"
