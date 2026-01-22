From: "Labdabeta" <Labdabeta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/anubis: TCP BINDs broken
Date: Thu, 22 Jan 2026 00:22:40 +0000
Message-ID: <482485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482485
X-GitHub-Login: Labdabeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The last update to the module (commit b574e17) adds an assertion that UNIX binds use the new working directory. Unfortunately, it doesn't check for the tcp network option, so it tries to verify that TCP ports are also in the new working directory.

### Steps to reproduce

Simply edit your `configuration.nix` to include something like:
```
services.anubis.instances.example = {
  enable = true;
  settings = {
    BIND_NETWORK = "tcp";
    BIND = ":18080";
    TARGET = "http://localhost:8080/";
  };
};
```
Then `nixos-rebuild switch`.

### Expected behaviour

Successful rebuild and instantiation of anubis binding to a TCP port.

### Screenshots

_No response_

### Relevant log output
```console
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/hqb4sx8i2hb0255myclq1ywgckz371cy-nixos-25.11/nixos/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/hqb4sx8i2hb0255myclq1ywgckz371cy-nixos-25.11/nixos/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/hqb4sx8i2hb0255myclq1ywgckz371cy-nixos-25.11/nixos/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - use the prefix "/run/anubis/anubis-<name>/" in services.anubis.instances.<name>.BIND and services.anubis.instances.<name>.METRICS_BIND
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
### Additional context

Note that the default metrics bind port seems to be the root cause of the issue, since it is by default a UNIX socket in the wrong directory.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.05 (Warbler), 25.05.813768.fd0ca39c92fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/hqb4sx8i2hb0255myclq1ywgckz371cy-nixos-25.11/nixos`

### Notify maintainers

@soopyc @nullcubee

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482485
