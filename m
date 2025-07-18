From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/torsocks: do not enable when tor client functionality is used
Date: Fri, 18 Jul 2025 15:42:48 +0000
Message-ID: <426419.patch.ba087392f762@nixpkgs.nixlore.dev>
In-Reply-To: <426419@nixpkgs.nixlore.dev>
References: <426419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426419/commits/ba087392f7627cba2dea6a2a0205f11e9923e4cd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torsocks is not required when serving a website over Tor and this
default is quite unexpected and surprising.
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 nixos/modules/services/security/torsocks.nix      | 3 +--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 086de91802f5..40d4ec599c74 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -150,6 +150,8 @@
 
 - The `services.siproxd` module has been removed as `siproxd` is unmaintained and broken with libosip 5.x.
 
+- `services.tor.torsocks.enable` no longer defaults to true if Tor and Tor client functionality is enabled.
+
 - `netbox-manage` script created by the `netbox` module no longer uses `sudo -u netbox` internally. It can be run as root and will change it's user to `netbox` using `runuser`
 
 - `services.gateone` has been removed as the package was removed such that it does not work.
diff --git a/nixos/modules/services/security/torsocks.nix b/nixos/modules/services/security/torsocks.nix
index 88f021f8a0c8..f78e9d1af295 100644
--- a/nixos/modules/services/security/torsocks.nix
+++ b/nixos/modules/services/security/torsocks.nix
@@ -38,8 +38,7 @@ in
     services.tor.torsocks = {
       enable = lib.mkOption {
         type = lib.types.bool;
-        default = config.services.tor.enable && config.services.tor.client.enable;
-        defaultText = lib.literalExpression "config.services.tor.enable && config.services.tor.client.enable";
+        default = false;
         description = ''
           Whether to build `/etc/tor/torsocks.conf`
           containing the specified global torsocks configuration.
