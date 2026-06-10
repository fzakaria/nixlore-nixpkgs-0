From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation/nixos-containers: malformed characters for IPv6 address
Date: Wed, 10 Jun 2026 23:21:48 +0000
Message-ID: <530543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530543
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hi, nixos-containers seems to use lib.network.ipv6.fromString now, which (quoting from d559eed93af199646f495f8ef4f91971743e480c ) "can parse the first two versions of an IPv6 address". Problem is, I use the third version and config for my containers is now "invalid".

> error: fd::192.168.100.12 contains malformed characters for IPv6 address

Please implement the third form or relax the check again. Thank you!

### Steps to reproduce

Try to use a "section 2.2.3" address of https://datatracker.ietf.org/doc/html/rfc4291#section-2.2 with nixos-containers.

Examples:
0:0:0:0:0:0:13.1.68.3
0:0:0:0:0:FFFF:129.144.52.38
or in compressed form:
::13.1.68.3
::FFFF:129.144.52.38

### Expected behaviour

It should work.

### Notify maintainers

@georgyo @rnhmjoj @woojiq 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/530543
