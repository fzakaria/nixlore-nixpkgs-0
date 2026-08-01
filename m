From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: `Group` references missing attribute when `cfg.user` is set
Date: Sat, 01 Aug 2026 01:34:32 +0000
Message-ID: <547947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547947
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

As of #544859, my system configuration fails to evaluate due to the introduction of the `paperless-secret-key` service. The `Group` attribute is set as follows:
 ```nix
systemd.services.paperless-secret-key.serviceConfig.Group = config.users.users.${cfg.user}.group;
````

In my system, however, the attribute set `users.users.${cfg.user}` does not exist, since the paperless service is running as a POSIX user via Kanidm, an external PAM module. Furthermore, creating the attribute set manually and setting `users.users.${cfg.user}.enable = false` fails, since the username is longer than 31 characters. Manually overriding the `Group` attribute also fails, since the config in the module is still evaluated, failing one of these assertions.
This seems to be a logic bug, since the `User` property is only set if `cfg.user == defaultUser` - but `Group` always references `users.users.${cfg.user}` regardless.

### Steps to reproduce

services.paperless = {
  enable = true;
  user = "AAAAAAAA-AAAA-AAAA-AAAA-AAAAAAAAAAAA";
};

### Expected behaviour

Module does not cause assertions to fail

### Screenshots

_No response_

### Relevant log output

```console
┏━ 1 Errors:
┃ error:
┃        … while calling the 'head' builtin
┃          at «github:NixOS/nixpkgs/1559d3daa3ecc813a650b79375ea61b6741b8746?narHash=sha256-LQy14TZp77TwbQf40gg1V3jo8FwJG0jGDkAH%2BzRHqg8%3D»/lib/attrsets.nix:1719:13:
┃          1718|           if length values == 1 || pred here (elemAt values 1) (head values) then
┃          1719|             head values
┃              |             ^
┃          1720|           else
┃
┃        … while evaluating the attribute 'value'
┃          at «github:NixOS/nixpkgs/1559d3daa3ecc813a650b79375ea61b6741b8746?narHash=sha256-LQy14TZp77TwbQf40gg1V3jo8FwJG0jGDkAH%2BzRHqg8%3D»/lib/modules.nix:1149:7:
┃          1148|     // {
┃          1149|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |       ^
┃          1150|       inherit (res.defsFinal') highestPrio;
┃
┃        … while evaluating the option `system.build.toplevel':
┃
┃        … while evaluating definitions from `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source/nixos/modules/system/activation/top-level.nix':
┃
┃        … while evaluating the option `users.users.AAAAAAAA-AAAA-AAAA-AAAA-AAAAAAAAAAAA.name':
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: evaluation aborted with the following error message: 'Username 'AAAAAAAA-AAAA-AAAA-AAAA-AAAAAAAAAAAA' is longer than 31 characters which is not allowed!'
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 13:18:41 after 6s
Error:
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))


┏━ 1 Errors:
┃ error:
┃        … while calling the 'head' builtin
┃          at «github:NixOS/nixpkgs/1559d3daa3ecc813a650b79375ea61b6741b8746?narHash=sha256-LQy14TZp77TwbQf40gg1V3jo8FwJG0jGDkAH%2BzRHqg8%3D»/lib/attrsets.nix:1719:13:
┃          1718|           if length values == 1 || pred here (elemAt values 1) (head values) then
┃          1719|             head values
┃              |             ^
┃          1720|           else
┃
┃        … while evaluating the attribute 'value'
┃          at «github:NixOS/nixpkgs/1559d3daa3ecc813a650b79375ea61b6741b8746?narHash=sha256-LQy14TZp77TwbQf40gg1V3jo8FwJG0jGDkAH%2BzRHqg8%3D»/lib/modules.nix:1149:7:
┃          1148|     // {
┃          1149|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |       ^
┃          1150|       inherit (res.defsFinal') highestPrio;
┃
┃        … while evaluating the option `system.build.toplevel':
┃
┃        … while evaluating definitions from `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source/nixos/modules/system/activation/top-level.nix':
┃
┃        … while evaluating the option `users.users.AAAAAAAA-AAAA-AAAA-AAAA-AAAAAAAAAAAA.group':
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: evaluation aborted with the following error message: 'Group name 'AAAAAAAA-AAAA-AAAA-AAAA-AAAAAAAAAAAA' is longer than 31 characters which is not allowed!'
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 13:04:26 after 6s
Error:
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))




┏━ 1 Errors:
┃ error:
┃        … while calling the 'head' builtin
┃          at «github:NixOS/nixpkgs/1559d3daa3ecc813a650b79375ea61b6741b8746?narHash=sha256-LQy14TZp77TwbQf40gg1V3jo8FwJG0jGDkAH%2BzRHqg8%3D»/lib/attrsets.nix:1719:13:
┃          1718|           if length values == 1 || pred here (elemAt values 1) (head values) then
┃          1719|             head values
┃              |             ^
┃          1720|           else
┃
┃        … while evaluating the attribute 'value'
┃          at «github:NixOS/nixpkgs/1559d3daa3ecc813a650b79375ea61b6741b8746?narHash=sha256-LQy14TZp77TwbQf40gg1V3jo8FwJG0jGDkAH%2BzRHqg8%3D»/lib/modules.nix:1149:7:
┃          1148|     // {
┃          1149|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
┃              |       ^
┃          1150|       inherit (res.defsFinal') highestPrio;
┃
┃        … while evaluating the option `system.build.toplevel':
┃
┃        … while evaluating definitions from `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source/nixos/modules/system/activation/top-level.nix':
┃
┃        … while evaluating the option `warnings':
┃
┃        … while evaluating definitions from `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source/nixos/modules/system/boot/systemd.nix':
┃
┃        … while evaluating the option `systemd.services.paperless-secret-key.serviceConfig':
┃
┃        … while evaluating definitions from `/nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source/nixos/modules/services/misc/paperless.nix':
┃
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃
┃        error: attribute 'AAAAAAAA-AAAA-AAAA-AAAA-AAAAAAAAAAAA' missing
┃        at «github:NixOS/nixpkgs/1559d3daa3ecc813a650b79375ea61b6741b8746?narHash=sha256-LQy14TZp77TwbQf40gg1V3jo8FwJG0jGDkAH%2BzRHqg8%3D»/nixos/modules/services/misc/paperless.…
┃           512|             User = cfg.user;
┃           513|             Group = config.users.users.${cfg.user}.group;
┃              |                     ^
┃           514|             UMask = "0077";
┣━━━
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 13:01:07 after 24s
Error:
   0: Failed to build configuration
   1: Command exited with status ExitStatus(Exited(1))

Location:
   crates/nh-core/src/command.rs:879
```

### Additional context

I have several services running as users which were not created via `users.users`, but in Kanidm, which is managed imperatively and works via a PAM module. For security, I use the UUID of the user, which happens to be longer than 31 characters. 

### System metadata

### Current system generation info (could not switch, nixpkgs version incorrect)  
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.14, NixOS, 26.11 (Zokor), 26.11.20260629.b5aa0fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source`

### Notify maintainers

@leona-ya @SuperSandro2000 @Atemu @erikarvstedt @ctheune

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547947
