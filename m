From: "jrddunbr" <jrddunbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixos/virtualization/ec2: add IPv6 IMDS fetch capability
Date: Sun, 04 Jan 2026 16:47:41 +0000
Message-ID: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897
X-GitHub-Login: jrddunbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the EC2 IMDS metadata fetcher script to support IPv6 endpoints. If you start an instance in an IPv6 subnet, if the EC2 instance gets an IPv6 address before the IPv4 address (extremely common), systemd will trigger the IMDS fetcher script and fail to fetch your NixOS configuration over IPv4, leaving you with a useless, unconfigured EC2 instance. This change at least allows the NixOS configuration to be fetched and applied.

I would consider fixing other portions of systemd/networkd configuration as mentioned in https://github.com/NixOS/amis/issues/110 to not prematurely allow other services to start because the wrong IP protocol stack is availalbe to be out of scope for this fix, simply because those issues are less critical to the successful boot of an EC2 instance with a valid NixOS configuration containing at minimum one of the following:

* An SSH key to SSH into the box
* A password hash to apply for use with the EC2 Serial Console
* Install the SSM Agent, so that you can use the SSM service to log into the box

Without any one of these authentication methods being able to be fetched from the EC2 User Data via IMDS, an IPv6 addressed NixOS EC2 instance is effectively unconfigurable without customizing the AMI from an IPv4-only network first. This greatly increases the barrier to entry for using Terraform to deploy the base NixOS image and deploy a basic configuration with IPv6. This is particularly painful since in AWS since 2023, using public IPv4 addresses cost $0.005/hr ($3.65/mo) where public IPv6 addresses currently are free.

---

Apologies, I really do not know how to test this change (I'm not familiar with the AMI build process), but I suspect it will work without issue.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476897
base-commit: a8526804aa49e877887c87dbd7327c08b43eb45f
