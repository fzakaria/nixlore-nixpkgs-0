From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Mon, 22 Sep 2025 21:34:20 +0000
Message-ID: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I wanted to setup crowdsec on my machine.

By reading the module options and file, I had the following config to start:
```nixos
services.crowdsec = {
    enable = true;

    localConfig = {
      acquisitions = [
        # Some acquisitions
      ];
    };

    hub = {
      collections = [
        # Some collections
        ...
      ];
    };
  };
```

However, with that configuration, the systemd service fails with the following fatal error: `loading api client: no API client section in configuration`.

I managed to get a working service (at least it does not fail and parses my logs) by adding the following to my configuration:
- `services.crowdsec.settings.general.api.server.enable = true`
  - To enable the local API since it seems to fail because it is disabled by default in the module
- `services.crowdsec.settings.general.lapi.credentialsFile = "/var/lib/crowdsec/lapi-credentials.yaml"`
  - Needed so that crowdsec generates the credentials file
- `systemd.tmpfiles.rules = [ "d /var/lib/crowdsec 0755 ${cfg.user} ${cfg.group}" ];`
  - Needed so that crowdsec has the rights to create the credentials file

I am only a begginner at crowdsec so maybe these should not be the defaults for everyone, but as a begginner, I spent quite some time trying to find out why it failed and what to tweak to try to fix it.
-> The modules defaults should generate a working crowdsec service so that begginner crowdsec users can begin using it, and after gaining more knowlege, configure it as they please

### Steps to reproduce

- Enable the module, define some acquisitions and collections
- The crowdsec service fails

### Expected behaviour

The crowdsec module can be simply enabled and generates a service that does not fail at startup

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250918.0147c2f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/wn3wblni1cm7plb1dvakqcmr31szqdgn-source`


### Notify maintainers

@M0ustach3
@TornaxO7
@06kellyjac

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445342
