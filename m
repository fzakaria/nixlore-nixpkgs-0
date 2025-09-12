From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: floorp-bin: called with unexpected argument 'cfg'
Date: Fri, 12 Sep 2025 02:07:38 +0000
Message-ID: <442254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442254
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After upgrading from floorp to floorp-bin im now getting this error on rebuilds 
```
       error: function 'anonymous lambda' called with unexpected argument 'cfg'
       at /nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/pkgs/by-name/fl/floorp-bin/package.nix:1:1:
            1| {
             | ^
            2|   wrapFirefox,
```

### Steps to reproduce

c5e7285f2dab94b7d4389797cab47e687bbe7551
```
programs.firefox = {
    enable = true;
    package = pkgs.floorp-bin;
 };
```
the code below previously worked
```
programs.firefox = {
    enable = true;
    package = pkgs.floorp;
  };
```

### Expected behaviour

to build correctly

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/lib/attrsets.nix:1701:13:
         1700|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1701|             head values
             |             ^
         1702|           else

       … while evaluating the attribute 'value'
         at /nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       … while evaluating the option `environment.systemPackages':

       … while evaluating definitions from `/nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/nixos/modules/programs/firefox.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'cfg'
       at /nix/store/bgvbjfqsb92ygbq6hmmwlhjrgz69av19-source/pkgs/by-name/fl/floorp-bin/package.nix:1:1:
            1| {
             | ^
            2|   wrapFirefox,
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250910.7c05be0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/cwh72kjm5fa9h5f9fdwpkd2wwxrig3pi-source`


### Notify maintainers

@christoph-heiss 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442254
