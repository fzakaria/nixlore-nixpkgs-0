From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cgit: nixos-rebuild throwing error: expected a Boolean but found null: null
Date: Fri, 09 Jan 2026 07:39:32 +0000
Message-ID: <478320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478320
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

My last successful rebuild on this node shows as:

```
2026-01-03 11:41:32  26.05.20260102.fb7944c  6.18.3
```

While running a rebuild today, it failed with the error output below.

### Steps to reproduce

I'm fairly certain it's [this block](https://arrakis.bitgnome.net/nipsy/git/nix/tree/hosts/arrakis/services.nix#n22) in combination with [this one](https://arrakis.bitgnome.net/nipsy/git/nix/tree/hosts/arrakis/services.nix#n156) where the interaction is occurring.

### Expected behaviour

nixos-rebuild succeeds

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `systemd.services.nginx.serviceConfig':

       … while evaluating definitions from `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.nginx.preStart':

       … while evaluating definitions from `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source/nixos/modules/services/web-servers/nginx/default.nix':

       … while evaluating the option `services.nginx.virtualHosts."arrakis.bitgnome.net".locations."~ /nipsy/git/.+/(info/refs|git-upload-pack)".fastcgiParams':

       … while evaluating definitions from `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source/nixos/modules/services/networking/cgit.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a Boolean but found null: null
       at /nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source/nixos/modules/services/networking/cgit.nix:322:40:
          321|                 }
          322|                 // lib.optionalAttrs (!cfg.gitHttpBackend.checkExportOkFiles) {
             |                                        ^
          323|                   GIT_HTTP_EXPORT_ALL = "1";
```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.3, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`
```

### Notify maintainers

@bjornfor @alyssais

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478320
