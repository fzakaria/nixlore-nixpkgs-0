From: "refold-sneak" <refold-sneak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation/oci-containers: autoStart=false is restarting service because of systemd service option restart=always
Date: Fri, 30 Jan 2026 18:00:04 +0000
Message-ID: <485417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485417
X-GitHub-Login: refold-sneak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When using the `virtualisation.oci-containers.containers.<name>.autoStart` option to create a container that runs one time because of a (systemd) trigger the service then always restarts and needs to be manually stopped.
I guess the solution could be to modify the `containers.<name>.autoStart` option so that it also changes the [systemd service restart](https://github.com/NixOS/nixpkgs/blob/fa83fd837f3098e3e678e6cf017b2b36102c7211/nixos/modules/virtualisation/oci-containers.nix#L539) option from `always` to `on-failure`.

thank you for your work on this module so far :)

### Steps to reproduce

- set `virtualisation.oci-containers.containers.<name>.autoStart = false`
- start the container with some one off task to finish
- container should restart after it finished the task and do it again

### Expected behaviour

container should not restart after successfull execution when using `autoStart = false`

### Screenshots

_No response_

### Relevant log output
```console
<datetime> <hostname> systemd[1]: podman-<name>.service: Consumed 35.501s CPU time, 756.5M memory peak, 3.3M written to disk, 63M incoming IP traffic, 694.2K outgoing IP traffic.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit podman-<name>.service completed and consumed the indicated resources.
<datetime> <hostname> systemd[1]: podman-<name>.service: Scheduled restart job, restart counter is at 1.
░░ Subject: Automatic restarting of a unit has been scheduled
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ Automatic restarting of the unit podman-renovate.service has been scheduled, as the result for
░░ the configured Restart= setting for the unit.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.05 (Warbler), 25.05.20260102.ac62194`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"agenix, nixos-25.05"`
 - nixpkgs: `not found`

### Notify maintainers

@Yethal
@Ma27
@emma-miler

(i could not find any `meta.maintainers` list so I copied the the mentions from [this issue](https://github.com/nixos/nixpkgs/issues/425167). I am sorry if I tagged someone who did not want this.

---

  **Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485417
