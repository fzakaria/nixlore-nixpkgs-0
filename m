From: "AmethystNightshade" <AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.crowdsec: Cannot enable local api
Date: Thu, 06 Nov 2025 18:34:41 +0000
Message-ID: <459224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459224
X-GitHub-Login: AmethystNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When i try to install the NixOS CrowdSec module and enable the local api, it fails to start, digging a bit turns up `/nix/store/22r4s6lqhl43jkazn51f3c18qwk894g4-gnugrep-3.12/bin/grep: ]: Permission denied
WARNING crowdsec local API is disabled because 'enable' is set to false 
Error: cscli capi register: local API is disabled -- this command must be run on the local API machine`

### Steps to reproduce

crowdsec portion of my system flake. a number of these are required for nixos to not complain about missing settings on a rebuild. the problem im getting seems to be when `services.crowdsec.settings.lapi.credentialsFile` is set

```
config.services.crowdsec = {
        enable = true;
        localConfig.acquisitions = [
          {
            journalctl_filter = [
              "_TRANSPORT=journal"
             ];
            labels = {
              type = "syslog";
            };
            source = "journalctl";
          }
          {
            journalctl_filter = [
              "_TRANSPORT=syslog"
             ];
            labels = {
              type = "syslog";
            };
            source = "journalctl";
          }
          {
            journalctl_filter = [
              "_TRANSPORT=stdout"
             ];
            labels = {
              type = "syslog";
            };
            source = "journalctl";
          }
          {
            journalctl_filter = [
              "_TRANSPORT=kernel"
             ];
            labels = {
              type = "syslog";
            };
            source = "journalctl";
          }
          {
            filenames = [
              "/var/log/audit"
            ];
            labels = {
              type = "syslog";
            };
            source = "file";
          }
        ];
        settings = {
          capi = {
            credentialsFile = "/etc/crowdsec/online_api_credentials.yaml";
          };
          lapi = {
            credentialsFile = "/etc/crowdsec/local_api_credentials.yaml";
          };
        };
      };
      crowdsec-firewall-bouncer.enable = true;
```

### Expected behaviour

for crowdsec setup to work with the local api enabled

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

my nixos flake config: [link](https://gitlab.com/Amethyst_Nightshade/nixos-flakes)


the [code](https://github.com/NixOS/nixpkgs/blob/50a3ecb498b77600e7140c6601752b3abda66539/nixos/modules/services/security/crowdsec.nix#L597) at line 597 seems to be missing a `[`

it should likely be 

`if [ ! ${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}" ]; then`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251105.ffcdcf9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ndig4f4dx8bmrmyr5vfm19g02r9l9ggm-source`

### Notify maintainers

@m0ustach3 
@TornaxO7
@acuteaangle 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459224
