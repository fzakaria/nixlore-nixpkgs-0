From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crowdsec: crowdsec-update-hub can't restart crowdsec
Date: Tue, 23 Dec 2025 23:45:33 +0000
Message-ID: <473707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473707
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I configured it that way:
```nix
      services.crowdsec = {
        enable = true;
        hub.collections = [
          "crowdsecurity/linux"
          "Dominic-Wagner/vaultwarden"
        ];
        settings.lapi.credentialsFile = "${config.age.secrets.crowdsec-lapi-credentials.path}";
        autoUpdateService = true;
        localConfig.acquisitions = [
          {
            source = "journalctl";
            journalctl_filter = [
              "SYSLOG_IDENTIFIER=vaultwarden"
            ];
            labels = {
              type = "syslog";
            };
          }
        ];
      };
```
Now I got this error:
```
[root@host:~]# journalctl -u crowdsec-update-hub --boot
Dez 24 00:04:26 host systemd[1]: Starting Update the crowdsec hub index...
Dez 24 00:04:27 host systemctl[180309]: Failed to reload crowdsec.service: Access denied
Dez 24 00:04:27 host systemctl[180309]: See system logs and 'systemctl status crowdsec.service' for details.
Dez 24 00:04:27 host systemd[1]: crowdsec-update-hub.service: Control process exited, code=exited, status=4/NOPERMISSION
Dez 24 00:04:27 host systemd[1]: crowdsec-update-hub.service: Failed with result 'exit-code'.
Dez 24 00:04:27 host systemd[1]: Failed to start Update the crowdsec hub index.
Dez 24 00:04:27 host systemd[1]: crowdsec-update-hub.service: Consumed 780ms CPU time, 62.6M memory peak, 920K memory swap peak, 322.8M read from disk, 5.8M written to disk.
```

### Steps to reproduce

Set `autoUpdateService = true` and wait for it to trigger (or maybe trigger it manually).

### Expected behaviour

No error

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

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
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473707
