From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openv3: OpenVPN requires but does not create nobody group
Date: Tue, 21 Oct 2025 23:24:29 +0000
Message-ID: <454389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454389
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have had a working OpenVPN configuration set up with



### Steps to reproduce

add this to configuration.nix and install old NixOS

`  programs.openvpn3.enable = true;
`
configure OpenVPN and run it for some time successfully.

upgrade to latest version and attempt to connect connect

### Expected behaviour

VPN should keep working as before

### Screenshots

_No response_

### Relevant log output

```console
Oct 22 00:08:33 kinga systemd[1]: Started OpenVPN instance ‘wawvpn’.
Oct 22 00:08:33 kinga openvpn[178442]: WARNING: INSECURE cipher (BF-CBC) with block size less than 128 bit (64 bit). >
Oct 22 00:08:33 kinga openvpn[178442]: failed to find GID for group nobody
Oct 22 00:08:33 kinga openvpn[178442]: Exiting due to fatal error
```

### Additional context

Simple temporary workaround

`sudo groupadd nobody`

and I'm happy. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11pre880095.5e2a59a5b1a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/5g1px1rk3l1kichqrlll18d3q5xx5b4p-nixos/nixos`




### Notify maintainers

@SCOTT-HAMILTON @JarvisCraft

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

and have some love for all your good work 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454389
