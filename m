From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nscd: DNS leaks through namespaces
Date: Sat, 26 Jul 2025 08:47:44 +0000
Message-ID: <428554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428554
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

nscd is well known for leaking DNS requests even if an application is isolated in its own network namespace. glibc will connect to the nscd socket and resolve the DNS query within the normal namespace. This breaks a common use case: Isolating applications using a VPN in a network namespace.

### Steps to reproduce

1. Create a new network namespace.
2. Setup some kind of internet connection.
3. Block all DNS requests (with iptables or nftables) in the new namespace.
4. Run `ping google.com` from inside the namespace.
5. Observe that the domain gets resolved.

### Expected behaviour

DNS requests should not leak. Traffic should never leave its network namespace.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Currently, the only way to work around this is to block the nscd socket inside the namespace. This is obviously not great as NixOS relies on nscd for NSS module lookup. Ideally, the nscd module (or nsncd) should be namespace aware.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@flokli @picnoir 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428554
