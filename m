From: "jriguera" <jriguera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation.oci-containers.containers: with Podman backend, parameter "serviceName" does not update "PODMAN_SYSTEMD_UNIT"
Date: Mon, 14 Jul 2025 18:13:21 +0000
Message-ID: <425167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425167
X-GitHub-Login: jriguera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Nixos module `virtualisation.oci-containers.containers` allows modifying the Systemd service unit name with the option:
```
serviceName = mkOption {
    type = types.str;
    default = "${cfg.backend}-${name}";
    defaultText = "<backend>-<name>";
    description = "Systemd service name that manages the container";
};
```
Defining this option changes the Systemd unit name, but it does not update the environment variable defined within the unit file `PODMAN_SYSTEMD_UNIT`.

### Steps to reproduce

Enable Podman as virtualisation backend:
```
# Use podman as OCI
virtualisation.podman = {
   enable = true;
   dockerCompat = true;
   # Required for containers under podman-compose to be able to talk to each other.
   defaultNetwork.settings.dns_enabled = true;
};

virtualisation.oci-containers.backend = "podman";
```
Define a container like:
```
 virtualisation.oci-containers.containers = {
   hello-world = {
     image = "quay.io/podman/hello;
     serviceName = "mynamespace-podman-hello";
     hostname = "hello";
     autoStart = true;
    };
};
```
The systemd unit is created with the name `mynamespace-podman-hello.service`

### Expected behaviour

Systemd UNIT file has defined the environment variable `PODMAN_SYSTEMD_UNIT=podman-hello-world.service`  instead of the real name `PODMAN_SYSTEMD_UNIT=mynamespace-podman-hello.service`

### Screenshots

` systemctl cat mynamespace-podman-hello.service`:
```
# /etc/systemd/system/mynamespace-podman-hello.service
[Unit]
After=network-online.target
Wants=network-online.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/6hffcccfq4rcbanvqqyr7nh3n20v7i4l-glibc-locales-2.40-66/lib/locale/locale-archive"
Environment="PATH=/nix/store/snh3bzqvf7i7807a1bpfzkw20v7qmicd-podman-5.4.1/bin:/nix/store/87fck6hm17chxjq7badb11mq036zbyv9-coreutils-9.7/bin:/nix/store/7y59hzi3svdj1xjddjn2k7km96pifcyl-findutils-4.10.0/bin:/nix/store/gqmr3gixlddz3667ba1iyqck3c0dkpvd-gnugrep-3.11/bin:/nix/store/clbb2cvigynr235ab5zgi18dyavznlk2-gnused-4.9/bin:/nix/store/if9>
Environment="TZDIR=/nix/store/qyihkwbhd70ynz380whj3bsxk1d2lyc4-tzdata-2025b/share/zoneinfo"
Environment=PODMAN_SYSTEMD_UNIT=podman-hello-world.service
ExecStart=/nix/store/fa2mqwn5cg00c9651m318lzn9qb6m3d4-unit-script-mynamespace-podman-hello-start/bin/mynamespace-podman-hello-start
ExecStartPre=/nix/store/0b5cymz3fd6qph92sfccqfnr2kfhhs5z-pre-start/bin/pre-start
ExecStop=/nix/store/w38nl5vycc678c6qrgm73px3nh5ffnmy-unit-script-mynamespace-podman-hello-pre-stop/bin/mynamespace-podman-hello-pre-stop
ExecStopPost=/nix/store/zgs33f84xga8dvd920pgv8gcn90qg485-unit-script-mynamespace-podman-hello-post-stop/bin/mynamespace-podman-hello-post-stop
NotifyAccess=all
Restart=always
RuntimeDirectory=hello-world
TimeoutStartSec=0
TimeoutStopSec=120
Type=notify
User=root

[Install]
WantedBy=multi-user.target
```
### Relevant log output
```console

```
### Additional context

The problem is in this line https://github.com/NixOS/nixpkgs/blob/6b33302e62c09ab7347e3db5955ae5a6e72ca06e/nixos/modules/virtualisation/oci-containers.nix#L561
which does not consider the parameter `serviceName` of the module.

A bit more context:
```
        // optionalAttrs (cfg.backend == "podman") {
          Environment = "PODMAN_SYSTEMD_UNIT=podman-${name}.service";
          Type = "notify";
          NotifyAccess = "all";
          Delegate = mkIf (container.podman.sdnotify == "healthy") true;
          User = effectiveUser;
          RuntimeDirectory = escapedName;
        };
```
To fix the issue, I think is enough by using the [systemd documented](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Specifiers) specifier "%n", avoiding the need to compute the final name. So the code would be, a bit simple:
```
        // optionalAttrs (cfg.backend == "podman") {
          Environment = "PODMAN_SYSTEMD_UNIT=%n";
          Type = "notify";
          NotifyAccess = "all";
          Delegate = mkIf (container.podman.sdnotify == "healthy") true;
          User = effectiveUser;
          RuntimeDirectory = escapedName;
        };
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250606.70c74b0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixpkgs-25.05"`
 - nixpkgs: `/nix/store/sdwk4zbmim2gmnhrph2sl38gnfrsla24-nixpkgs-25.05/nixpkgs`

### Notify maintainers

@Yethal
@Ma27
@emma-miler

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425167
