From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: NixOS after #441065
Date: Fri, 10 Oct 2025 02:01:21 +0000
Message-ID: <450521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450521
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Master

### Steps to reproduce

build any NixOS config with master

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/ah457r7af5sqnwcc520l9ay89615k6lj-source/lib/attrsets.nix:1701:13:
         1700|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1701|             head values
             |             ^
         1702|           else

       … while evaluating the attribute 'value'
         at /nix/store/ah457r7af5sqnwcc520l9ay89615k6lj-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/ah457r7af5sqnwcc520l9ay89615k6lj-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/ah457r7af5sqnwcc520l9ay89615k6lj-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.suid-sgid-wrappers.serviceConfig':

       … while evaluating definitions from `/nix/store/ah457r7af5sqnwcc520l9ay89615k6lj-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.suid-sgid-wrappers.script':

       … while evaluating definitions from `/nix/store/ah457r7af5sqnwcc520l9ay89615k6lj-source/nixos/modules/security/wrappers/default.nix':

       … while evaluating the option `security.wrappers.ksystemstats_intel_helper.source':

       … while evaluating definitions from `/nix/store/ah457r7af5sqnwcc520l9ay89615k6lj-source/nixos/modules/services/desktop-managers/plasma6.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `NIX_LDFLAGS` attribute is of type null.
```

### Additional context

https://github.com/booxter/nixpkgs/blob/694ac98bd67e148f55e2ad9b2fba4213b00c7ad3/pkgs/os-specific/linux/nftables/default.nix#L69

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.11, NixOS, 25.11 (Xantusia), 25.11.20251009.54a5387`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/zmk2slp7kpgnaidagl7d72lrvxsxkn2h-source`

### Notify maintainers

@SuperSandro2000 @philiptaron can you please check the build on your systems?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450521
