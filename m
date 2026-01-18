From: "Aroshold" <Aroshold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Winboat: Unable to install docker image
Date: Sun, 18 Jan 2026 08:06:00 +0000
Message-ID: <481256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481256
X-GitHub-Login: Aroshold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I try to install a winboat image via docker on my machine, it crashes. No docker container or volume are being created and logs in .winboat show that:
`2025-10-28 17:32:33 | ERROR | Failed to get WinBoat status, is Docker installed?
2025-10-28 17:32:33 | ERROR | Error: Command failed: docker ps -a --filter "name=WinBoat" --format "{{.Names}}"
/bin/sh: line 1: docker: command not found

2025-10-28 17:38:49 | ERROR | Failed to get WinBoat status, is Docker installed?
2025-10-28 17:38:49 | ERROR | Error: Command failed: docker ps -a --filter "name=WinBoat" --format "{{.Names}}"
permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Get "http://%2Fvar%2Frun%2Fdocker.sock/v1.51/containers/json?all=1&filters=%7B%22name%22%3A%7B%22WinBoat%22%3Atrue%7D%7D": dial unix /var/run/docker.sock: connect: permission denied
`
and then after downloading images:
`2026-01-14 06:47:09 | ERROR | Failed to copy OEM assets: Error: EACCES: permission denied, copyfile '/nix/store/ka0j55wrz5n0lfbxgyglh5s44bvnxrf1-winboat-0.9.0/share/winboat/guest_server/RDPApps.reg' -> '/home/aroshold/.winboat/oem/RDPApps.reg'
2026-01-14 06:47:09 | INFO | New state: "Install Error"
2026-01-14 06:47:09 | ERROR | Errors encountered, could not complete the installation steps.
2026-01-14 06:47:09 | ERROR | Error: EACCES: permission denied, copyfile '/nix/store/ka0j55wrz5n0lfbxgyglh5s44bvnxrf1-winboat-0.9.0/share/winboat/guest_server/RDPApps.reg' -> '/home/aroshold/.winboat/oem/RDPApps.reg'
2026-01-18 07:54:00 | INFO | Starting installation...
2026-01-18 07:54:00 | INFO | New state: "Creating Compose File"
2026-01-18 07:54:00 | INFO | Removed home folder sharing as per user configuration
2026-01-18 07:54:00 | INFO | New state: "Creating OEM Assets"
2026-01-18 07:54:00 | INFO | Creating OEM assets
2026-01-18 07:54:00 | INFO | Guest server source path: /nix/store/ka0j55wrz5n0lfbxgyglh5s44bvnxrf1-winboat-0.9.0/share/winboat/guest_server
2026-01-18 07:54:00 | ERROR | Failed to copy OEM assets: Error: EACCES: permission denied, copyfile '/nix/store/ka0j55wrz5n0lfbxgyglh5s44bvnxrf1-winboat-0.9.0/share/winboat/guest_server/RDPApps.reg' -> '/home/aroshold/.winboat/oem/RDPApps.reg'
2026-01-18 07:54:00 | INFO | New state: "Install Error"
2026-01-18 07:54:00 | ERROR | Errors encountered, could not complete the installation steps.
2026-01-18 07:54:00 | ERROR | Error: EACCES: permission denied, copyfile '/nix/store/ka0j55wrz5n0lfbxgyglh5s44bvnxrf1-winboat-0.9.0/share/winboat/guest_server/RDPApps.reg' -> '/home/aroshold/.winboat/oem/RDPApps.reg'
`

### Steps to reproduce

Install winboat from unstable
Add user to docker group
Proceed installing default Windows 10 Pro image on winboat

### Expected behaviour

Image installing normally and winboat functioning properly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers

@Rexcrazy804 
@ppom0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481256
