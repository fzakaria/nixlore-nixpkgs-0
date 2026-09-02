From: "sysvinit" <sysvinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/network-interfaces-scripted: address unit ordering blocks NFS unmounting on shutdown
Date: Wed, 02 Sep 2026 14:12:01 +0000
Message-ID: <559162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559162
X-GitHub-Login: sysvinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

In #515773 the dependency structure of the systemd units in scripted networking was refactored. As a result the units responsible for address configuration (`network-addresses-FOO.service`) are now no longer necessarily pulled in by any top-level target or service, and are instead started asynchronously when the corresponding kernel network device is detected or created (to better handle hotplugging scenarios). However, as the address configuration units may only have ordering constraints on the respective kernel devices, this means that systemd can have a lot of freedom for sequencing these units relative to the rest of the system during startup and shutdown.

The systemd manual says that mount units for network filesystems such as NFS will automatically get dependencies on `remote-fs-pre.target`, `network.target` and `network-online.target`. However, interfaces which do not have the machine's default route (or if the default route isn't configured using `networking.defaultGateway{,6}`) do not have their address units added to `network-online.target`. If a host has NFS mounts on servers which are not reachable via the default route, then there is no ordering constraint to prevent systemd from stopping the address unit for the interface over which the server is accessed before the mount is detached at shutdown – the local IP addresses are removed too early, which prevents the NFS client from communicating the unmount to the server. This can lead to hangs in the shutdown process while systemd waits for the mount stop job to time out.

While I've observed this issue in 26.05, I believe it's still present in unstable too.

### Steps to reproduce

I've written a NixOS test which triggers this problem in this gist: https://gist.github.com/sysvinit/09a8dc5e03ec472dada00c3e7d933ef6.

### Expected behaviour

The systemd units responsible for address configuration on network interfaces should be configured to allow NFS mounts to be detached cleanly and without blocking the shutdown procedure.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Adding `After=` constraints for the address configuration units to `remote-fs-pre.target` seems to fix this issue. Running the NixOS test I linked above with `--arg fixNfsOrdering true` ensures that the target has these ordering constraints, which causes the test to pass.

### System metadata

Taken from a spare NixOS 26.05 machine at Flying Circus, but I've run the NixOS test above against the current 26.05 stable branch.

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/yhnfk390yh055d2rsgkjd06a44m25dlj-nixos/nixos/nixpkgs`
 ```

### Notify maintainers

@rnhmjoj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559162
