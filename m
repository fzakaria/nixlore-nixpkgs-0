From: "dastarruer" <dastarruer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/calibre-web: Service fails to build
Date: Wed, 10 Sep 2025 23:06:11 +0000
Message-ID: <441911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441911
X-GitHub-Login: dastarruer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Enabling the calibre-web module gives me an error.
 
This is my calibre config:
```nix
{...}: {
  services.calibre-web = {
    enable = true;
    openFirewall = true;

    # Very secure i know but i cant be bothered to figure out how to give calibre-web access to $HOME
    user = "dastarruer";

    listen = {
      ip = "0.0.0.0"; # bind to all interfaces so other devices can connect
      port = 8083;
    };

    options = {
      # Enabling this means metadata.db will be read only. this is a stupid thing and i hate it
      # calibreLibrary = /home/dastarruer/Documents/calibre;

      enableBookConversion = true;
      enableBookUploading = true;
    };
  };
}
```

### Steps to reproduce

1. Set services.calibre-web = true;
2. Rebuild system

### Expected behaviour

Calibre-web usually works just fine

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source/lib/attrsets.nix:1581:13:
         1580|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1581|             head values
             |             ^
         1582|           else

       … while evaluating the attribute 'value'
         at /nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."systemd/system".source':

       … while evaluating the option `systemd.units."calibre-web.service".text':

       … while evaluating definitions from `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source/nixos/modules/system/boot/systemd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { CACHE_DIR = "/var/cache/calibre-web"; }
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/dastarruer/.dotfiles#nixosConfigurations."dastarruer".config.system.build.toplevel' --impure --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-rc4, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`

### Notify maintainers

@stepbrobd 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441911
