From: "nyarla" <nyarla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/calibre-web: could not enable to calibre-web service on master branch
Date: Tue, 09 Sep 2025 02:00:48 +0000
Message-ID: <441359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441359
X-GitHub-Login: nyarla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)  3938007a75be18120dc3b18638b74c9a5ec96600

### Describe the bug

I updated my system to *master* branch at the commit 3938007a75be18120dc3b18638b74c9a5ec96600, I could not enable to `services.calibre-web` service.

The `calibre-web` module contains `systemd.services.calibre-web.serviceConfig.environment.CACHE_DIR`, but it throws `error: cannot coerce a set to a string: { CACHE_DIR = "/var/cache/calibre-web"; }`.

I guess that this error happend by `environment.CACHE_DIR` was contianed by `systemd.services.calibre-web.serviceConfig`. So the right code is `systemd.services.calibre-web.environment.CACHE_DIR`?

https://github.com/NixOS/nixpkgs/blob/3938007a75be18120dc3b18638b74c9a5ec96600/nixos/modules/services/web-apps/calibre-web.nix#L178-L189

### Steps to reproduce

```nix
services.calibre-web.enable = true;
```

### Expected behaviour

The calibre-web service was enabled.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007/lib/attrsets.nix:1581:13:
         1580|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1581|             head values
             |             ^
         1582|           else

       … while evaluating the attribute 'value'
         at /nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc."systemd/system".source':

       … while evaluating the option `systemd.units."calibre-web.service".text':

       … while evaluating definitions from `/nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007/nixos/modules/system/boot/systemd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { CACHE_DIR = "/var/cache/calibre-web"; }
```

### Additional context

the workaround is:

```nix
  systemd.services.calibre-web.serviceConfig.environment = lib.mkForce "";
  systemd.services.calibre-web.serviceConfig.Environment = "/var/cache/calibre-web";
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-xanmod1, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/4pa143x4ssplhx8xsd128yy3ca0faa34-nixpkgs-patched-3938007`

NOTE:

My nixpkgs is patched for some configuration, but `calibre-web` module doesn't patched.

### Notify maintainers

@pborzenkov 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441359
