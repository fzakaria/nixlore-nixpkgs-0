From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lk-jwt-service: LIVEKIT_FULL_ACCESS_HOMESERVERS environment variable must be set to the homeserver(s) you intend to serve
Date: Fri, 04 Dec 2026 17:32:50 +0000
Message-ID: <597583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597583
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

The systemd unit constantly fails on NixOS 26.11 with the following message:
```
lk-jwt-service[12938]: LIVEKIT_FULL_ACCESS_HOMESERVERS environment variable must be set to the homeserver(s) you intend to serve — see README for guidance
```

### Steps to reproduce

Use of the following configuration:
```nix
services.lk-jwt-service = {
      enable = true;
      port = 8666;
      keyFile = config.sops.templates."synapse-livekit-secret.txt".path;
      livekitUrl = "wss://${config.my.synapse.domain}/livekit/sfu";
    }
```

### Expected behaviour

The systemd unit should start correctly with no warnings/errors.

### Screenshots

_No response_

### Relevant log output

```console
lk-jwt-service[12938]: LIVEKIT_FULL_ACCESS_HOMESERVERS environment variable must be set to the homeserver(s) you intend to serve — see README for guidance
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.20261203.dd3cfca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/yz0i776xhxf4b7q61jwh4al5fllcx4g4-source`

### Notify maintainers

@Henry-Hiles 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/597583
