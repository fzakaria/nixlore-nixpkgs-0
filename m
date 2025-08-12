From: "StrangeGirlMurph" <StrangeGirlMurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sunshine: bugs and settings limitations
Date: Tue, 12 Aug 2025 10:47:07 +0000
Message-ID: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I think I found a couple of problems with sunshine. Some bugs and some things are probably just outdated. Sorted by urgency:

--- 
Even with a simple setup like this:

```nix
services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
};
```

I can't just setup everything in the sunshine webui. Whatever I do the `apps.json` somehow always ends up read-only:

```fish
» ls -al .config/sunshine/
drwxr-xr-x    - murphy 12 Aug 12:19 .
drwxr-xr-x    - murphy 12 Aug 12:29 ..
.r--r--r--  679 murphy 12 Aug 12:19 apps.json
drwxr-xr-x    - murphy 11 Aug 16:00 covers
drwxr-xr-x    - murphy 16 Jul 17:52 credentials
.rw-r--r--  188 murphy 12 Aug 12:13 sunshine.conf
.rw-r--r-- 6,3k murphy 12 Aug 12:29 sunshine.log
.rw-r--r-- 1,5k murphy 16 Jul 17:55 sunshine_state.json
```

This prevents any changes I make in the webuis Applications tab from actually getting applied when I hit save. I have limited knowledge of the inner workings of the source but it seems like the file creation always triggers even when it's not supposed to:
https://github.com/NixOS/nixpkgs/blob/85dbfc7aaf52ecb755f87e577ddbe6dbbdbc1054/nixos/modules/services/networking/sunshine.nix#L30

---

The definition of the settings in the source doesn't allow for all possible values. A config following the [documentation](https://docs.lizardbyte.dev/projects/sunshine/latest/md_docs_2configuration.html#global_prep_cmd) like this:

```nix
services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
    settings = {
      gamepad = "switch";
      "global_prep_cmd" = [
        {
          do = "${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor output.DP-2.mode.\${SUNSHINE_CLIENT_WIDTH}x\${SUNSHINE_CLIENT_HEIGHT}@144";
          undo = "${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor output.DP-2.mode.3440x1440@144";
          elevated = false;
        }
      ];
    };
    applications = {
      env = {
        PATH = "$(PATH):$(HOME)/.local/bin";
      };
      apps = [
        {
          name = "Desktop";
          image_path = "desktop.png";
        }
      ];
    };
  };
```

Gives me the following error:

```
error:
       … while calling the 'head' builtin
         at /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/lib/modules.nix:1085:7:
         1084|     // {
         1085|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1086|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."systemd/user".source':

       … while evaluating the option `systemd.user.units."sunshine.service".text':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/system/boot/systemd/user.nix':

       … while evaluating the option `systemd.user.services.sunshine.serviceConfig':

       … while evaluating definitions from `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source/nixos/modules/services/networking/sunshine.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `services.sunshine.settings.global_prep_cmd' is not of type `atom (null, bool, int, float or string)'. Definition values:
       - In `/nix/store/0k11ndh2m2pq4sy95blvych245cxaq7w-source/hosts/TARS/configuration.nix':
           [
             {
               do = "/nix/store/yhr8wg2sgnwm9cmdkkrki3nan1mp1xp2-libkscreen-6.4.3/bin/kscreen-doctor output.DP-2.mode.\${SUNSHINE_CLIENT_WIDTH}x\${SUNSHINE_CLIENT_HEIGHT}@144";
               elevated = false;
               undo = "/nix/store/yhr8wg2sgnwm9cmdkkrki3nan1mp1xp2-libkscreen-6.4.3/bin/kscreen-doctor output.DP-2.mode.3440x1440@144";
           ...
```

---

There are also a few dead links in the source/documentation: https://github.com/NixOS/nixpkgs/blob/85dbfc7aaf52ecb755f87e577ddbe6dbbdbc1054/nixos/modules/services/networking/sunshine.nix#L63

Also this should probably say `applications` in the end:
https://github.com/NixOS/nixpkgs/blob/85dbfc7aaf52ecb755f87e577ddbe6dbbdbc1054/nixos/modules/services/networking/sunshine.nix#L84

A small note telling the user that sunshine is setup as a user service might be nice too. Idk how this is usually handled. Took me a few moments to realize why I couldn't find it with `systemctl status sunshine`.

Thanks!


### Steps to reproduce

- Setup `services.sunshine` like above
- Rebuild your system

### Expected behaviour

When applications is not set the webui should work as expected and the global_prep_cmd option should be valid.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250726.17f6bd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source`

### Notify maintainers

@devusb 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433058
