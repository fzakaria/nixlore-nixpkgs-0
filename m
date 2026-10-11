From: "Mounir IDRASSI" <mounir.idrassi@amcrypto.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualbox-guest: fix VBoxClient foreground execution
Date: Sun, 11 Oct 2026 06:14:40 +0000
Message-ID: <572712.patch.62efc741acd4@nixpkgs.nixlore.dev>
In-Reply-To: <572712@nixpkgs.nixlore.dev>
References: <572712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572712/commits/62efc741acd458c021c3dbd972d289e07aac92c0
X-GitHub-Login: idrassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @ prefix makes systemd treat the first argument after the executable
as argv[0]. With verbose logging disabled, this consumes --foreground.
VBoxClient then daemonizes and the user service repeatedly restarts.
When verbose logging is enabled, --verbose is consumed instead.

Remove @ so VBoxClient receives all its options. Checked the generated
units with both verbose settings and confirmed that systemd preserves
the arguments for all four services. An equivalent local override also
kept the VMSVGA client running without automatic restarts.

Assisted-by: Codex (GPT-6-Astra)
---
 nixos/modules/virtualisation/virtualbox-guest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index a40c2886f659..9cdd402c4710 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -24,7 +24,7 @@ let
     preStart = "${pkgs.bash}/bin/bash -c \"if [ -z $DISPLAY ]; then exit 1; fi\"";
     serviceConfig = {
       ExecStart =
-        "@${cfg.package}/bin/VBoxClient VBoxClient"
+        "${cfg.package}/bin/VBoxClient"
         + (lib.strings.optionalString verbose " --verbose")
         + " --foreground ${serviceArgs}";
       # Wait after a failure, hoping that the display environment is ready after waiting
