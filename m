From: "Follpvosten" <Follpvosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gotosocial: startup after boot (or restarted network) fails when configured to use s3
Date: Thu, 31 Jul 2025 06:31:29 +0000
Message-ID: <429761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429761
X-GitHub-Login: Follpvosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

when the gotosocial service starts up and is configured to use s3, it attempts to connect to the s3 endpoint and if that fails, it exists with an error.

because in nixos' systemd unit for gotosocial, `RestartSec` is at the default of 100ms and the service only depends on `network.target`, not `network-online.target`, this means that if s3 is configured and DNS is not ready yet when gotosocial startup is attempted, it just fails 5 times (within 3 seconds on my system) and then gives up. this means I have to manually ssh in and start the service after my server reboots.

it also happens when I deploy an update which restarts the network stack, because it attempts to start gotosocial earlier or in parallel with the networking.

note that it's possible I wouldn't have this issue without using dhcp. I left my networking config mostly at the defaults.

possible ways to fix this:
- simple: make the unit always depend on `network-online.target` instead of `network.target`.
- smart: make the unit depend on network-online.target when `storage-backend` is set to `"s3"` (maybe depend on minio.service instead of that's enabled and configured as the `storage-s3-endpoint`)
- questionable: increase `RestartSec` and/or configure `RestartSteps` and `RestartMaxDelaySec`

I have a [commit](https://github.com/NixOS/nixpkgs/commit/8a5087d075e5256230ce98ebbd6374cadeebfe7c) on my fork of nixpkgs that implements the first approach. I think it's sensible because federation would also fail when DNS is not working yet. let me know if I should just PR with that.

### Steps to reproduce

configure gotosocial with s3, reboot.

### Expected behaviour

gotosocial is started with the rest of the system.

### Screenshots

_No response_

### Relevant log output

```console
Jul 30 19:55:20 kcloud-nix systemd[1]: Started ActivityPub social network server.
Jul 30 19:55:24 kcloud-nix gotosocial[1621]: 2025/07/30 19:55:24 error executing command: error opening storage backend: error opening s3 storage: Get "https://b5c1.fra1.idrivee2-95.com/karp>
Jul 30 19:55:24 kcloud-nix systemd[1]: gotosocial.service: Main process exited, code=exited, status=1/FAILURE
Jul 30 19:55:24 kcloud-nix systemd[1]: gotosocial.service: Failed with result 'exit-code'.
Jul 30 19:55:24 kcloud-nix systemd[1]: gotosocial.service: Consumed 974ms CPU time, 91.4M memory peak, 170.5M read from disk.
Jul 30 19:55:24 kcloud-nix systemd[1]: gotosocial.service: Scheduled restart job, restart counter is at 1.
Jul 30 19:55:24 kcloud-nix systemd[1]: Started ActivityPub social network server.
Jul 30 19:55:25 kcloud-nix gotosocial[1676]: 2025/07/30 19:55:25 error executing command: error opening storage backend: error opening s3 storage: Get "https://b5c1.fra1.idrivee2-95.com/karp>
Jul 30 19:55:25 kcloud-nix systemd[1]: gotosocial.service: Main process exited, code=exited, status=1/FAILURE
Jul 30 19:55:25 kcloud-nix systemd[1]: gotosocial.service: Failed with result 'exit-code'.
Jul 30 19:55:25 kcloud-nix systemd[1]: gotosocial.service: Consumed 433ms CPU time, 69.8M memory peak, 670.5K read from disk.
Jul 30 19:55:25 kcloud-nix systemd[1]: gotosocial.service: Scheduled restart job, restart counter is at 2.
Jul 30 19:55:25 kcloud-nix systemd[1]: Started ActivityPub social network server.
Jul 30 19:55:26 kcloud-nix gotosocial[1699]: 2025/07/30 19:55:26 error executing command: error opening storage backend: error opening s3 storage: Get "https://b5c1.fra1.idrivee2-95.com/karp>
Jul 30 19:55:26 kcloud-nix systemd[1]: gotosocial.service: Main process exited, code=exited, status=1/FAILURE
Jul 30 19:55:26 kcloud-nix systemd[1]: gotosocial.service: Failed with result 'exit-code'.
Jul 30 19:55:26 kcloud-nix systemd[1]: gotosocial.service: Scheduled restart job, restart counter is at 3.
Jul 30 19:55:26 kcloud-nix systemd[1]: Started ActivityPub social network server.
Jul 30 19:55:26 kcloud-nix gotosocial[1715]: 2025/07/30 19:55:26 error executing command: error opening storage backend: error opening s3 storage: Get "https://b5c1.fra1.idrivee2-95.com/karp>
Jul 30 19:55:26 kcloud-nix systemd[1]: gotosocial.service: Main process exited, code=exited, status=1/FAILURE
Jul 30 19:55:26 kcloud-nix systemd[1]: gotosocial.service: Failed with result 'exit-code'.
Jul 30 19:55:26 kcloud-nix systemd[1]: gotosocial.service: Consumed 416ms CPU time, 69.2M memory peak, 267.5K read from disk.
Jul 30 19:55:27 kcloud-nix systemd[1]: gotosocial.service: Scheduled restart job, restart counter is at 4.
Jul 30 19:55:27 kcloud-nix systemd[1]: Started ActivityPub social network server.
Jul 30 19:55:27 kcloud-nix gotosocial[1733]: 2025/07/30 19:55:27 error executing command: error opening storage backend: error opening s3 storage: Get "https://b5c1.fra1.idrivee2-95.com/karp>
Jul 30 19:55:27 kcloud-nix systemd[1]: gotosocial.service: Main process exited, code=exited, status=1/FAILURE
Jul 30 19:55:27 kcloud-nix systemd[1]: gotosocial.service: Failed with result 'exit-code'.
Jul 30 19:55:27 kcloud-nix systemd[1]: gotosocial.service: Scheduled restart job, restart counter is at 5.
Jul 30 19:55:27 kcloud-nix systemd[1]: gotosocial.service: Start request repeated too quickly.
Jul 30 19:55:27 kcloud-nix systemd[1]: gotosocial.service: Failed with result 'exit-code'.
Jul 30 19:55:27 kcloud-nix systemd[1]: Failed to start ActivityPub social network server.
```

### Additional context

note that I have not explicitly tested whether this also happens on unstable, but I am very sure it does still happen on unstable because the service definition has not changed compared to 25.05.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.20250729.b62d813`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/x0i0chiqdc629ivslfd7yjxxfcm5swgf-source`

### Notify maintainers

@blakesmith 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429761
