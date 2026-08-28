From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/containers: `extraVeths` provides no option to set name on host
Date: Fri, 28 Aug 2026 20:51:45 +0000
Message-ID: <557505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557505
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`containers.<name>.extraVeths.<veth-name>` must be unique across the host. This is because `<veth-name>` is inserted into `--network-veth-extra=<veth-name>`, where the first value maps to the name on the host (and the second value, or the first if unspecified, becomes the name on the container). Non-unique host interfaces lead to failures with a confusing error message.

The only way to resolve this failure is to rename the veth to be host-unique, which also renames the interface inside of the container.

### Steps to reproduce

1. Create two containers
2. Create an `extraVeth` with an identical name on both
3. Observe failure of one or both containers
4. Observe there is no way to resolve the error without changing the container-side name

### Expected behaviour

There is a way to resolve the problem without requiring making the name inside each container unique.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

In my opinion the `extraVeths.<name>` name should correspond to the interface name inside of the container, given it's scoped within the container's optionspace.

I think the best way to resolve this is to create a new option, `extraVeths.<name>.hostInterfaceName`, which can be used to specify a unique name on the host. To avoid any backwards compatibility issues, it can be set by default to simply `extraVeths.<name>`, producing a flag of `--network-veth-extra=<name>:<name>`, which is equivalent to the previous output. Alternatively, we could automatically key the host interface name by container name, e.g. `<ct-name>-<veth-name>`, but that could create breakage if the length of the interface goes over 15 characters, which feels likely.

With this option the flag becomes: `--network-veth-extra=${cfg.hostInterfaceName}:${name}`.

Creating the separate option would also allow us to document that the name must be unique across the host, which currently isn't documented anywhere.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260819.ffb3c9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/jpnpv93s5ppfb1kbvfp8qa763vfb4fjb-source`

### Notify maintainers

No maintainers, some people with recent commits:

@rnhmjoj @lschuermann @georgyo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/557505
