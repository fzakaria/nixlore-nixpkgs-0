From: "mlaga97" <mlaga97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.cockpit: Default settings result in failed websocket connection for localhost access
Date: Sat, 18 Oct 2025 21:47:20 +0000
Message-ID: <453337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453337
X-GitHub-Login: mlaga97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Default configuration for cockpit results in failed connection for localhost connection if https is not explicitly given.

### Steps to reproduce

1. Add the following to configuration.nix and rebuild:
```
services.cockpit.enable = true;
services.cockpit.openFirewall = true;
```
2. Attempt to log in at http://localhost:9090
3. Observe the following error:
```
Connection failed
There was an unexpected error while connecting to the machine.
Messages related to the failure might be found in the journal:
journalctl -u cockpit
```
4. Add the following to configuration.nix and rebuild:
```
services.cockpit.settings.WebService.Origins = lib.mkForce "http://localhost:9090 https://localhost:9090";
```
5. Re-attempt to log in at http://localhost:9090
6. Login should succeed as expected


A similar issue also occurs if port is set to something other than 9090 without specifying WebService.Origins.

### Expected behaviour

Default configuration should either allow http://localhost:CONFIGURED_PORT or automatically redirect to https

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250815.ad7196a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.1
 - nixpkgs: `/nix/store/fbnlawcsvls3033n9ddi81grgw030881-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/453337
