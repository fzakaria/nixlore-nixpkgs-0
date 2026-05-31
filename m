From: "kmicklas" <kmicklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nix-serve: IPv6 disabled by default module configuration
Date: Sun, 31 May 2026 12:09:47 +0000
Message-ID: <526317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526317
X-GitHub-Login: kmicklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`nix-serve` (when run manually outside the NixOS module) by default listens on both IPv4 and IPv6. However the NixOS option `services.nix-serve.bindAddress` defaults to `0.0.0.0`, which has the effect of disabling IPv6.

Setting `services.nix-serve.bindAddress` to the empty string resolves the issue, but I'm not sure if this would be considered a safe change to the default.

### Steps to reproduce

Set `services.nix-serve.enable = true;` in NixOS and try to connect to it over IPv6.

You can also see the behavior in the logs of `nix-serve`.

```bash
nix-serve --listen :5001
```
shows
```text
2026/05/31-10:45:47 Starman::Server (type Net::Server::PreFork) starting! pid(168190)
Resolved [*]:50001 to [::]:50001, IPv6
Not including resolved host [0.0.0.0] IPv4 because it will be handled by [::] IPv6
Binding to TCP port 50001 on host :: with IPv6
Setting gid to "100 100 1 57 62 67 100 302"
```

but

```bash
nix-serve --listen 0.0.0.0:5001
```
shows
```text
2026/05/31-10:46:06 Starman::Server (type Net::Server::PreFork) starting! pid(168484)
Binding to TCP port 5001 on host 0.0.0.0 with IPv4
Setting gid to "100 100 1 57 62 67 100 302"
```

### Expected behaviour

IPv6 should be supported by default.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/526317
