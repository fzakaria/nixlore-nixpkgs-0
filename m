From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains-toolbox 3.8.1-88030: Download 404s for x86_64-linux
Date: Wed, 07 Oct 2026 17:25:53 +0000
Message-ID: <571434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571434
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When building a derivation with jetbrains-toolbox 3.8.1.88030, it tries to download from URL `https://download-cdn.jetbrains.com/toolbox/jetbrains-toolbox-3.8.1.88030.tar.gz`, which is currently 404ing.

(I built this derivation on another NixOS machine some days ago and it worked, so I guess JB took down this URL since then...)

### Steps to reproduce

`NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#jetbrains-toolbox` on a NixOS machine.

### Expected behaviour

It should be able to download.

### Screenshots

_No response_

### Relevant log output

```console
❯ NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#jetbrains-toolbox
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
ldconfig> structuredAttrs is enabled
jetbrains-toolbox> structuredAttrs is enabled
source> structuredAttrs is enabled
source> trying https://download-cdn.jetbrains.com/toolbox/jetbrains-toolbox-3.8.1.88030.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
error: builder for '/nix/store/g6g5mbb4irazy536ii01dnp6i56lfivy-source.drv' failed with exit code 1;
       last 21 log lines:
       > structuredAttrs is enabled
       >
       > trying https://download-cdn.jetbrains.com/toolbox/jetbrains-toolbox-3.8.1.88030.tar.gz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
               nix log /nix/store/g6g5mbb4irazy536ii01dnp6i56lfivy-source.drv
error: 1 dependencies of derivation '/nix/store/328ih1vgsvjgk9bw6n309n52pnzqz4ji-jetbrains-toolbox-3.8.1.88030-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xn457ssdc1hwz75fzn79jqrcrh01paf2-jetbrains-toolbox-3.8.1.88030.drv' failed to build
```

### Additional context

_No response_

### System metadata

- version: `nix-env (Lix, like Nix) 2.95.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/06j1ymvybr8z3ckwyxw1bh87ahx1i938-lix-2.95.3/share`
 - nixpkgs: `/nix/store/5wwvz80gd6v1z981bsrvr7c1vhkyc3as-source`

### Notify maintainers

@ners @fabiob

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571434
