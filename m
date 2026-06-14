From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/containers: localMacAddress option does not work for interfaces under extraVeths
Date: Sun, 14 Jun 2026 19:18:15 +0000
Message-ID: <531758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531758
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

With Nixos containers, one may create a container-side interface with the new (to 26.05) `localMacAddress` option. This will assign a specific mac address to the interface within the container, something that was inconvenient prior. However, the option doesn't function on interfaces defined within `extraVeths`. Interfaces defined under the container itself work as expected.

The following will succeed (a hostBridge interface `eth0` will be created with the specified mac address inside the container):
```nix
containers.mycontainer = {
  autoStart = true;
  privateNetwork = true;
  # Define interface under container
  hostBridge = "br0";
  localMacAddress = "02:00:00:00:00:01";  # Created interface will adopt this mac addess
...
```

Whereas the following will fail to assign the specified mac address to the created interface `vb-mycontainer` inside the container:
```nix
containers.mycontainer = {
  autoStart = true;
  privateNetwork = true;
  # Define interface under extraVeths
  extraVeths.vb-mycontainer = {
    hostBridge = "br0";
    localMacAddress = "02:00:00:00:00:01";  # Created interface will ignore this option in favor of a random mac
  };
...
```

### Steps to reproduce

Create a container with `privateNetwork = true` and define an interface under `extraVeths` with `localMacAddress` set to some value (as seen above). Login to the container using `nixos-container root-login mycontainer` and run `ip a`. Observe the mac address on the interface defined with `extraVeths`, the mac address will not match the specified `localMacAddress`.

### Expected behaviour

The created interface inside the container should adopt the specified mac address when using the `extraVeths` option, like it would if the interface was defined on the container without the `extraVeths` option. This is fine for containers where only one interface is needed, however even then it can cause inconvenience because one may want to specify a name for the created interface inside the container.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/531758
