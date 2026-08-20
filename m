From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.nginx.lua.enable: can't load resty.core
Date: Thu, 20 Aug 2026 21:40:07 +0000
Message-ID: <554827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554827
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Setting `servìces.nginx.lua.enable = true` results in failure to load the `resty.core` module.

### Steps to reproduce

Enable `services.nginx.lua.enable` on ffb3c9b700e759be2ef13237c9d8f953b32a1e46

### Expected behaviour

Start an nginx service with lua enabled.

### Screenshots

_No response_

### Relevant log output

```console
$ journalctl -e -u nginx.service
Aug 20 23:32:13 n100poe systemd[1]: Starting Nginx Web Server...
Aug 20 23:32:14 n100poe nginx-pre-start[4252]: nginx: the configuration file /nix/store/y8adpgr1cdj6ma1sq81dar7l8xgx34vg-nginx.conf syntax is ok
Aug 20 23:32:14 n100poe nginx-pre-start[4252]: nginx: configuration file /nix/store/y8adpgr1cdj6ma1sq81dar7l8xgx34vg-nginx.conf test is successful
Aug 20 23:32:14 n100poe systemd[1]: Started Nginx Web Server.
Aug 20 23:32:14 n100poe nginx[4254]: nginx: [alert] failed to load the 'resty.core' module (https://github.com/openresty/lua-resty-core); ensure you are using an OpenResty release from https>
Aug 20 23:32:14 n100poe systemd[1]: nginx.service: Main process exited, code=exited, status=1/FAILURE
Aug 20 23:32:14 n100poe systemd[1]: nginx.service: Failed with result 'exit-code'.
```

### Additional context

related but different issue: https://github.com/NixOS/nixpkgs/issues/227759 (stale, refers to the package, not the newly introduced option).

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260819.ffb3c9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-unstable"`
 - nixpkgs: `/nix/store/jpnpv93s5ppfb1kbvfp8qa763vfb4fjb-source`
```

### Notify maintainers


@helsinki-Jo 
@Ma27 
@leona-ya 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/554827
