From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openssh: set many defaults to null
Date: Tue, 16 Dec 2025 12:33:48 +0000
Message-ID: <471334.patch.c3968774929e@nixpkgs.nixlore.dev>
In-Reply-To: <471334@nixpkgs.nixlore.dev>
References: <471334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471334/commits/c3968774929ece85f6eda9a5f7a54f13f0a0e10c
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Having a shorter /etc/ssh/sshd_config, thus making it
easier to audit.

Since we default to upstream's defaults, we can safely default these
to null.

Per https://man.openbsd.org/sshd_config :

* LogLevel default is INFO.
* UseDNS default is "no".
* X11Forwarding default is "no".
* PermitRootLogin default is "prohibit-password".
* KbdInteractiveAuthentication default is "yes".
* GatewayPorts default is "no".
* StrictModes default is "yes".
---
 nixos/modules/programs/ssh.nix                 |  2 +-
 nixos/modules/services/networking/ssh/sshd.nix | 16 ++++++++--------
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 508d1961c770..2f5db9d7a7f3 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -317,7 +317,7 @@ in
     programs.ssh.setXAuthLocation = lib.mkDefault (
       config.services.xserver.enable
       || config.programs.ssh.forwardX11 == true
-      || config.services.openssh.settings.X11Forwarding
+      || config.services.openssh.settings.X11Forwarding == true
     );
 
     assertions = [
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index d4457560dbf1..7f4fa65fdef5 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -485,7 +485,7 @@ in
                     "DEBUG3"
                   ]
                 );
-                default = "INFO"; # upstream default
+                default = null;
                 description = ''
                   Gives the verbosity level that is used when logging messages from {manpage}`sshd(8)`. Logging with a DEBUG level
                   violates the privacy of users and is not recommended.
@@ -497,7 +497,7 @@ in
               };
               UseDns = lib.mkOption {
                 type = lib.types.nullOr lib.types.bool;
-                default = false;
+                default = null;
                 description = ''
                   Specifies whether {manpage}`sshd(8)` should look up the remote host name, and to check that the resolved host name for
                   the remote IP address maps back to the very same IP address.
@@ -507,7 +507,7 @@ in
               };
               X11Forwarding = lib.mkOption {
                 type = lib.types.nullOr lib.types.bool;
-                default = false;
+                default = null;
                 description = ''
                   Whether to allow X11 connections to be forwarded.
                 '';
@@ -520,7 +520,7 @@ in
                 '';
               };
               PermitRootLogin = lib.mkOption {
-                default = "prohibit-password";
+                default = null;
                 type = lib.types.nullOr (
                   lib.types.enum [
                     "yes"
@@ -536,14 +536,14 @@ in
               };
               KbdInteractiveAuthentication = lib.mkOption {
                 type = lib.types.nullOr lib.types.bool;
-                default = true;
+                default = null;
                 description = ''
                   Specifies whether keyboard-interactive authentication is allowed.
                 '';
               };
               GatewayPorts = lib.mkOption {
                 type = lib.types.nullOr lib.types.str;
-                default = "no";
+                default = null;
                 description = ''
                   Specifies whether remote hosts are allowed to connect to
                   ports forwarded for the client.  See
@@ -587,7 +587,7 @@ in
               };
               StrictModes = lib.mkOption {
                 type = lib.types.nullOr (lib.types.bool);
-                default = true;
+                default = null;
                 description = ''
                   Whether sshd should check file modes and ownership of directories
                 '';
@@ -857,7 +857,7 @@ in
 
       assertions = [
         {
-          assertion = if cfg.settings.X11Forwarding then cfgc.setXAuthLocation else true;
+          assertion = if cfg.settings.X11Forwarding == true then cfgc.setXAuthLocation else true;
           message = "cannot enable X11 forwarding without setting xauth location";
         }
         {
