From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/openthread-border-router: otbr-web cannot access local otbr-agent
Date: Mon, 03 Aug 2026 18:44:51 +0000
Message-ID: <548896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548896
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`otbr-agent` is running as root. `otbr-web` is running as its own `orbr-web` user. As far as I can tell, the latter is communicating to the agent via its CLI socket at `/run/openthread-wpan0.sock`, which is `root:root 700`.

I think we need an `otbr` group to run the web interface as and make the socket accessible by it?

### Steps to reproduce

```
services.openthread-border-router.enable = true;
services.openthread-border-router.web.enable = true;
```

### Expected behaviour

The web interface can connect to the agent and display its state.

### Screenshots

_No response_

### Relevant log output

```console
Aug 03 20:28:04 home systemd[1]: Started OpenThread Border Router Web Interface.
Aug 03 20:28:04 home otbr-web[91166]: otbr-web[91166]: [ERR ]-WEB-----: OpenThread daemon is not running.
Aug 03 20:28:04 home otbr-web[91166]: [ERR ]-WEB-----: OpenThread daemon is not running.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260801.148bab9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/j3wl46dgzlyr8bhqh0k24any86x0wn1j-source`

### Notify maintainers

@JamieMagee @leonm1 @mrene 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548896
