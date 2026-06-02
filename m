From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Tue, 02 Jun 2026 17:03:22 +0000
Message-ID: <525738.r4411924760@nixpkgs.nixlore.dev>
In-Reply-To: <525738@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#pullrequestreview-4411924760
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Re the strict/lazy behaviour I [was questioning](https://github.com/NixOS/nixpkgs/pull/525738#discussion_r3327323507).

## Usage audit

Aside from the assertion itself, `defaultSession` is only used to populate the internal `sessionData.autologinSession` value:
https://github.com/NixOS/nixpkgs/blob/ecbe4c551d9be61e342cc3fc4534388b6b746282/nixos/modules/services/display-managers/default.nix#L226-L232

I did a quick audit of current consumers of `autologinSession`:

Results
```shell
$ rg --before-context 2 --after-context 2 autologinSession nixos/modules
nixos/modules/services/display-managers/plasma-login-manager.nix-      Autologin = {
nixos/modules/services/display-managers/plasma-login-manager.nix-        User = dmcfg.autoLogin.user;
nixos/modules/services/display-managers/plasma-login-manager.nix:        Session = "${dmcfg.sessionData.autologinSession}.desktop";
nixos/modules/services/display-managers/plasma-login-manager.nix-      };
nixos/modules/services/display-managers/plasma-login-manager.nix-    };
--
nixos/modules/services/display-managers/ly.nix-  // optionalAttrs dmcfg.autoLogin.enable {
nixos/modules/services/display-managers/ly.nix-    auto_login_service = "ly-autologin";
nixos/modules/services/display-managers/ly.nix:    auto_login_session = dmcfg.sessionData.autologinSession;
nixos/modules/services/display-managers/ly.nix-    auto_login_user = dmcfg.autoLogin.user;
nixos/modules/services/display-managers/ly.nix-  };
--
nixos/modules/services/display-managers/ly.nix-    assertions = [
nixos/modules/services/display-managers/ly.nix-      {
nixos/modules/services/display-managers/ly.nix:        assertion = dmcfg.autoLogin.enable -> dmcfg.sessionData.autologinSession != null;
nixos/modules/services/display-managers/ly.nix-        message = ''
nixos/modules/services/display-managers/ly.nix-          ly auto-login requires that services.displayManager.defaultSession is set.
--
nixos/modules/services/display-managers/gdm.nix-        preStart = lib.optionalString (defaultSessionName != null) ''
nixos/modules/services/display-managers/gdm.nix-          # Set default session in session chooser to a specified values – basically ignore session history.
nixos/modules/services/display-managers/gdm.nix:          ${setSessionScript}/bin/set-session ${config.services.displayManager.sessionData.autologinSession}
nixos/modules/services/display-managers/gdm.nix-        '';
nixos/modules/services/display-managers/gdm.nix-      };
--
nixos/modules/services/display-managers/sddm.nix-  cfgFile = iniFmt.generate "sddm.conf" (lib.recursiveUpdate defaultConfig cfg.settings);
nixos/modules/services/display-managers/sddm.nix-
nixos/modules/services/display-managers/sddm.nix:  autoLoginSessionName = "${dmcfg.sessionData.autologinSession}.desktop";
nixos/modules/services/display-managers/sddm.nix-
nixos/modules/services/display-managers/sddm.nix-  compositorCmds = {
--
nixos/modules/services/display-managers/dms-greeter.nix-        set -euo pipefail
nixos/modules/services/display-managers/dms-greeter.nix-
nixos/modules/services/display-managers/dms-greeter.nix:        session="${sessionData.autologinSession}"
nixos/modules/services/display-managers/dms-greeter.nix-        desktops="${sessionData.desktops}"
nixos/modules/services/display-managers/dms-greeter.nix-
--
nixos/modules/services/display-managers/dms-greeter.nix-      }
nixos/modules/services/display-managers/dms-greeter.nix-      {
nixos/modules/services/display-managers/dms-greeter.nix:        assertion = cfgAutoLogin.enable -> sessionData.autologinSession != null;
nixos/modules/services/display-managers/dms-greeter.nix-        message = ''
nixos/modules/services/display-managers/dms-greeter.nix-          dms-greeter auto-login requires services.displayManager.defaultSession to be set,
--
nixos/modules/services/display-managers/default.nix-      sessionNames = lib.concatMap (p: p.providedSessions) cfg.sessionPackages;
nixos/modules/services/display-managers/default.nix-      # We do not want to force users to set defaultSession when they have only single DE.
nixos/modules/services/display-managers/default.nix:      autologinSession =
nixos/modules/services/display-managers/default.nix-        if cfg.defaultSession != null then
nixos/modules/services/display-managers/default.nix-          cfg.defaultSession
--
nixos/modules/services/x11/display-managers/lightdm.nix-      autologin-user = ${dmcfg.autoLogin.user}
nixos/modules/services/x11/display-managers/lightdm.nix-      autologin-user-timeout = ${toString cfg.autoLogin.timeout}
nixos/modules/services/x11/display-managers/lightdm.nix:      autologin-session = ${sessionData.autologinSession}
nixos/modules/services/x11/display-managers/lightdm.nix-    ''}
nixos/modules/services/x11/display-managers/lightdm.nix-    ${optionalString (xcfg.displayManager.setupCommands != "") ''
--
nixos/modules/services/x11/display-managers/lightdm.nix-      }
nixos/modules/services/x11/display-managers/lightdm.nix-      {
nixos/modules/services/x11/display-managers/lightdm.nix:        assertion = dmcfg.autoLogin.enable -> sessionData.autologinSession != null;
nixos/modules/services/x11/display-managers/lightdm.nix-        message = ''
nixos/modules/services/x11/display-managers/lightdm.nix-          LightDM auto-login requires that services.displayManager.defaultSession is set.
```
Consumers generally either null-check it or interpolate it into generated configuration files; I did not find any code paths that perform additional validation, attribute lookups, or other operations that would be likely to fail before assertion evaluation.

## Empirical test

I had a look at my [personal config](https://github.com/MattSturgeon/nix-config/blob/1a188bb94c25eefcc41a05e6eb8299644d5db443/modules/nixos/login.nix) to see if it uses the affected options. Luckily it does use it via the `gdm` display-manager modules.

### Methodology

For quickly testing your PR against my config, I vendored your patched `nixos/modules/services/display-managers/default.nix` as `display-managers.nix` and added the following to one of my modules:

Module import toggle
```nix
# TOGGLE the PR:
imports = lib.optionals true [
{
  disabledModules = [
    (modulesPath + "/services/display-managers/default.nix")
  ];
}
../../display-managers.nix
];
```
### Testing existing code:

Adding a `services.displayManager.defaultSession = ""` (as suggested in the option description):

Results
```nix
$ nix eval .#nixosConfigurations.matebook.config.services.displayManager.defaultSession
warning: Git tree '/home/matt/config/main' is dirty
error:
       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/45cf63e030188dd38532669b2450182bfc2d4653?narHash=sha256-33WNQ5sssy%2B8%2BxhUz953aEnjR1Oh828j0DgLU1TfMqE%3D»/lib/modules.nix:1169:7:
         1168|     // {
         1169|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1170|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `services.displayManager.defaultSession':

       … while evaluating the attribute 'mergedValue'
         at «github:NixOS/nixpkgs/45cf63e030188dd38532669b2450182bfc2d4653?narHash=sha256-33WNQ5sssy%2B8%2BxhUz953aEnjR1Oh828j0DgLU1TfMqE%3D»/lib/modules.nix:1266:5:
         1265|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1266|     mergedValue =
             |     ^
         1267|       if isDefined then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Default graphical session, '', not found.
       Valid names for 'services.displayManager.defaultSession' are:
         gnome
```
```nix
$ nix eval .#nixosConfigurations.matebook.config.system.build.toplevel
warning: Git tree '/home/matt/config/main' is dirty
error:
       … while calling the 'head' builtin
         at «github:NixOS/nixpkgs/45cf63e030188dd38532669b2450182bfc2d4653?narHash=sha256-33WNQ5sssy%2B8%2BxhUz953aEnjR1Oh828j0DgLU1TfMqE%3D»/lib/attrsets.nix:1712:13:
         1711|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1712|             head values
             |             ^
         1713|           else

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/45cf63e030188dd38532669b2450182bfc2d4653?narHash=sha256-33WNQ5sssy%2B8%2BxhUz953aEnjR1Oh828j0DgLU1TfMqE%3D»/lib/modules.nix:1169:7:
         1168|     // {
         1169|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1170|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/0ha618ixhy3gvpim0lxylwhb3qsf1mxi-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/0ha618ixhy3gvpim0lxylwhb3qsf1mxi-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.display-manager.serviceConfig':

       … while evaluating definitions from `/nix/store/0ha618ixhy3gvpim0lxylwhb3qsf1mxi-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.display-manager.preStart':

       … while evaluating definitions from `/nix/store/0ha618ixhy3gvpim0lxylwhb3qsf1mxi-source/nixos/modules/services/display-managers/generic.nix':

       … while evaluating the option `services.displayManager.generic.preStart':

       … while evaluating definitions from `/nix/store/0ha618ixhy3gvpim0lxylwhb3qsf1mxi-source/nixos/modules/services/display-managers/gdm.nix':

       … while evaluating the option `services.displayManager.defaultSession':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Default graphical session, '', not found.
       Valid names for 'services.displayManager.defaultSession' are:
         gnome
```
### Testing with the PR:

Results
```nix
$ nix eval .#nixosConfigurations.matebook.config.services.displayManager.defaultSession
warning: Git tree '/home/matt/config/main' is dirty
""
```
```nix
$ nix eval .#nixosConfigurations.matebook.config.system.build.toplevel
warning: Git tree '/home/matt/config/main' is dirty
error:
       … while calling the 'head' builtin
         at «github:NixOS/nixpkgs/45cf63e030188dd38532669b2450182bfc2d4653?narHash=sha256-33WNQ5sssy%2B8%2BxhUz953aEnjR1Oh828j0DgLU1TfMqE%3D»/lib/attrsets.nix:1712:13:
         1711|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1712|             head values
             |             ^
         1713|           else

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/45cf63e030188dd38532669b2450182bfc2d4653?narHash=sha256-33WNQ5sssy%2B8%2BxhUz953aEnjR1Oh828j0DgLU1TfMqE%3D»/lib/modules.nix:1169:7:
         1168|     // {
         1169|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1170|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/0ha618ixhy3gvpim0lxylwhb3qsf1mxi-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - Default graphical session, '', not found.
       Valid names for 'services.displayManager.defaultSession' are:
         gnome
```
### Summary

The behavioural change introduced by this PR is intentional and appropriate: the ad-hoc type `check` is removed and the assertion moves to the standard NixOS centralized assertions.

A quick audit of current consumers did not reveal any obvious paths that would fail before assertion evaluation, and testing against my own configuration behaved as expected.

LGTM, let's merge.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
