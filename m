From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kea: Kea services should have RuntimeDirectoryPreserve=False by default
Date: Wed, 01 Apr 2026 19:04:07 +0000
Message-ID: <505771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505771
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Currently `RuntimeDirectoryPreserve` is set to true here: https://github.com/NixOS/nixpkgs/blob/2c11772a60dd14353d2c9c16b7e86b4deb3b330f/nixos/modules/services/networking/kea.nix#L288 

However, Kea can be configured with a control socket using e.g.

```  services.kea.dhcp4 = {
    enable = true;
    settings = {
      control-socket = {
        socket-type = "unix";
        socket-name = "/run/kea/kea4-ctrl-socket";
      };
```

If kea crashes with this config, a lock file is retained at `/run/kea/kea4-ctrl-socket.lock` and the service cannot be restarted until the lockfile is manually removed.

This causes problems for something as vital to the network infrastructure as Kea since without it running once leases are up the router itself cannot be connected to.

### Steps to reproduce

1. Use config with the default `RuntimeDirectoryPreserve` setting and a control socket configured
3. Let or make Kea crash
4. Kea cannot restart due to the `kea4-ctrl-socket.lock` file

### Expected behaviour

Should default to true

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I've raised this as a bug rather than a PR following Chesterton's Fence principle, I have no idea why it's set to true originally so problably needs some discussion before merging but certainly forcing it to false fixes the issue I had on the occasion kea crashed and my whole network went down as a result.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`




### Notify maintainers

@mweinelt 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505771
