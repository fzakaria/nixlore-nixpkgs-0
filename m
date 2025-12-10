From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: cscli: no config file
Date: Wed, 10 Dec 2025 07:31:41 +0000
Message-ID: <469519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469519
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi,
when I type `cscli scenarios list` into my console, I get this `Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory`. Thats true, there is no config file. When I use `systemctl cat crowdsec` to find the version in the nix store and add this, all is fine. Complete output:
```
[root@host:~]# cscli scenarios list
Error: while reading yaml file: open /etc/crowdsec/config.yaml: no such file or directory

[root@host:~]# cscli scenarios list -c /nix/store/238q4rbz8fih6gpyd81mjc4pc3f9c7v2-crowdsec.yaml
──────────────────────────────────────────────────────────────────────────────────────────────────
 SCENARIOS                                                                                        
──────────────────────────────────────────────────────────────────────────────────────────────────
 Name                           📦 Status    Version  Local Path                                  
──────────────────────────────────────────────────────────────────────────────────────────────────
 Dominic-Wagner/vaultwarden-bf  ✔️  enabled  0.3      /etc/crowdsec/scenarios/vaultwarden-bf.yaml 
──────────────────────────────────────────────────────────────────────────────────────────────────
```

### Steps to reproduce

Have a config like this an try any cscli command that needs a config (like scenarios list, decisions list, ...).
```nix
crowdsec = {
        enable = true;
        hub.collections = [ "Dominic-Wagner/vaultwarden" ];
        settings.lapi.credentialsFile = "${config.age.secrets.crowdsec-lapi-credentials.path}";
        localConfig.acquisitions = [
          {
            source = "journalctl";
            journalctl_filter = [
              "SYSLOG_IDENTIFIER=vaultwarden"
            ];
            labels = {
              type = "vaultwarden";
            };
          }
        ];
      };
```

### Expected behaviour

cscli works without always looking where the actuall config is stored

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I'm fairly new to Crowdsec, I want to use the lapi on another machine, where also a firewall bouncer is in place. The nixos system pointed above should only scan the logs from my application (Vaultwarden) and report the IPs (and maybe other infos) to the lapi machine. I think my setup is correct (I can see both via the Crowdsec website), only to give more information to this.
Also a question: why is there prometheus enabled?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-2-pve, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@06kellyjac @urandom2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469519
