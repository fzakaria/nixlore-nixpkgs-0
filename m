From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/virtualisation/podman: `virtualisation.podman.defaultNetwork.settings` written to a path podman no longer reads
Date: Thu, 15 Oct 2026 18:25:23 +0000
Message-ID: <574549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574549
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`virtualisation.podman.defaultNetwork.settings` is turned into a file at `/etc/containers/networks/podman.json`, but the podman packaged in nixpkgs resolves its network config directory to the graph root (`/var/lib/containers/storage/networks`). The file in `/etc` is never read, so the option has no effect and fails silently.

Concretely, even with `dns_enabled = true`, DNS on the default `podman` network is never enabled and `aardvark-dns` is never started.


### Steps to reproduce

1. NixOS config:

```nix
virtualisation.podman = {
  enable = true;
  defaultNetwork.settings.dns_enabled = true;
};
virtualisation.oci-containers = {
  backend = "podman";
  containers.foo = { image = "docker.io/library/alpine"; cmd = [ "sleep" "infinity" ]; };
};
```

2. Rebuild, let the container start, then observe the setting is not applied:

```
$ podman network inspect podman | grep dns_enabled
          "dns_enabled": false,

$ ss -lnup | grep ':53'
# (empty -- aardvark-dns is not running)

$ podman exec foo cat /etc/resolv.conf
nameserver 1.1.1.1        # host DNS, not the network gateway
```

3. The file the module writes *does* exist and *does* say `dns_enabled: true`, it is simply not read:

```
$ cat /etc/containers/networks/podman.json
{
  "dns_enabled": true,
  ...
}
```

### Expected behaviour

`virtualisation.podman.defaultNetwork.settings` is applied. For `dns_enabled = true` that means `podman network inspect podman` reports `dns_enabled: true` and `aardvark-dns` listens on the network gateway (`10.88.0.1:53`).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

- A working workaround is to override where podman's network config gets read from:
```nix
virtualisation.containers.containersConf.settings.network.network_config_dir = "/etc/containers/networks";
```
- podman's own documentation states the rootful default network config directory is `/etc/containers/networks`. But here the effective default seems to be `$graphroot/networks` (which the docs describe as the *rootless* default), so either podman's default changed or the nixpkgs build differs -- either way the module's write path no longer matches what the binary reads.
- An alternative fix on the nixpkgs side would be to write the network file to the graph root instead (`$graphroot/networks`).

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.12.95.6, NixOS, 26.05 (Yarara), 26.05.20261008.7c8764b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- nixpkgs: `/nix/store/caswzvky10pm1m7rhdizrai4mh7wa6z4-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574549
