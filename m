From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/moonshine: Improve uinput handling
Date: Thu, 17 Sep 2026 09:25:56 +0000
Message-ID: <564148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564148
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thanks for adding this module for this package, I've now switched to it from sunshine:)

### Issue(s)
I noticed a possible issue in the module, similar to an issue the sunshine module had, which was resolved in https://github.com/NixOS/nixpkgs/pull/493109
(correspoding issue: https://github.com/NixOS/nixpkgs/issues/455737#issuecomment-3451112321)

In that issue, as K900 had told me, using `hardware.uinput.enable = true;` was preferred to using `boot.kernelModules = [ "uinput" ];` as it set up some more stuff around uinput.

Also the user had to be added to the `uinput` group, but **not** inside the module, as this was a **security risk**; the user had to manually change their configuration.

Lastly, is it possible that we don't need to add the user to the `input` group (since they're added to `uinput` instead)?

### Proposal
I suggest 3 changes to the module https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/moonshine.nix to fix all the aforementioned issues
1. Replace these lines that add `uinput` and `uhid` to `boot.kernelModules` https://github.com/NixOS/nixpkgs/blob/e4caf499375786508498640f10e67f9ec40dea00/nixos/modules/services/networking/moonshine.nix#L126-L129 with
    ```nix
    hardware.uinput.enable = true;
    boot.kernelModules = [
      "uhid"
    ];
    ```
1. Remove this line that adds the user to the `input` group https://github.com/NixOS/nixpkgs/blob/e4caf499375786508498640f10e67f9ec40dea00/nixos/modules/services/networking/moonshine.nix#L184
1. Add either an assertion or a `system.preSwitchChecks` at the end, which would prompt the user to add themselves to the `uinput` group if they haven't
    - Suggestion for an assertion (I find it neater than the `system.preSwitchChecks`)
        ```nix
        assertions = [
          {
            assertion = (builtins.elem "uinput" config.users.users.${cfg.user}.extraGroups);
            message = ''
              Moonshine misconfiguration!
              Please add the user ${cfg.user} to the extraGroups uinput, by adding this to your conifugration:
              "users.users.${cfg.user}.extraGroups = [ \"uinput\" ];"
            '';
          }
        ];
        ```
    - Suggestion for a `system.preSwitchChecks`
        ```nix
        system.preSwitchChecks = {
          # Asks the user to add themselves to the "uinput" group 
          moonshineUserNotInGroups = ''
            if ! ${pkgs.coreutils}/bin/groups ${cfg.user} | ${pkgs.coreutils}/bin/grep -wq uinput ; then 
              ${pkgs.coreutils}/bin/echo "Moonshine misconfiguration!"
              ${pkgs.coreutils}/bin/echo "Please add the user ${cfg.user} to the extraGroups uinput, by adding this to your conifugration:"
              ${pkgs.coreutils}/bin/echo "\"users.users.${cfg.user}.extraGroups = [ \"uinput\" ];\""
              false
            fi
          '';
        };
        ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564148
