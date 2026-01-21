From: "bitestring" <bitestring@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firewalld: Incorrect mapping of rp_filter values to checkReversePath
Date: Wed, 21 Jan 2026 21:59:11 +0000
Message-ID: <482438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482438
X-GitHub-Login: bitestring
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)
- Stable (25.11)

### Describe the bug

NixOS's firewalld backend is incorrectly mapping `networking.firewall.checkReversePath` values to the sysctl's `net.ipv4.conf.all.rp_filter` values. Because of this, it's weakening the firewall and also affects usecases like Tailscale where loose filtering is preferred.

As per the kernel [documentation here](https://www.kernel.org/doc/html/latest/networking/ip-sysctl.html), to have "loose" filtering rp_filter should be 2 not 1 as currently implemented here

https://github.com/NixOS/nixpkgs/blob/6f9801f0e743a5eea0de577aaac051663ec2716c/nixos/modules/services/networking/firewall-firewalld.nix#L21

```
boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" =
      if cfg.checkReversePath == false then
        0
      else if cfg.checkReversePath == "loose" then
        1
      else
        2;
```



### Steps to reproduce

 1. Set NixOS firewall to use firewalld backend in configuration.nix
  ```
 networking.firewall.enable = true;
 networking.firewall.backend = "firewalld";
 ```
 2. Set reverse path filtering to loose mode (or strict mode)
  ```
 networking.firewall.checkReversePath = "loose";
 ```
 3. Switch to the new configuration
 4. Observe the kernel params being set by sysctl
 ```
 $  sysctl -a | grep rp_filter
 ```

### Expected behaviour

`net.ipv4.conf.all.rp_filter = 1` should have been `net.ipv4.conf.all.rp_filter = 2`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260118.77ef7a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/k2qc4rkw61g6927q0wf040vssy7z51a1-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482438
