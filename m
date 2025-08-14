From: "aporro1" <aporro1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/podman: doesn't replace the docker socket with a symlink to its own
Date: Thu, 14 Aug 2025 11:12:49 +0000
Message-ID: <433630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433630
X-GitHub-Login: aporro1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When switching a machine that previously had docker set up to podman with the docker compatibility option the podman.socket service fails.  This does not happen to systems that never had docker installed in the first place resulting in builds influenced by state, this to my limited understanding is either an issue of the docker module not cleaning up after itself when removed or the podman module not more assertively cleaning up the file and replacing it with its own symlink 

### Steps to reproduce

1) create a machine with the latest stable nixos version
2) add the option virtualisation.docker.enable = true; and rebuild
3) run sudo docker ps (or docker ps if you add your user to the docker group)
4) replace virtualisation.docker.enable = true; with virtualisation.docker.enable = false; virtualisation.podman.enable = true; and virtualisation.podman.dockerSocket.enable = true; while also adding the docker-client package and rebuild
5) at this point sudo docker ps should be unable to connect to the daemon and journalctl -u podman.socket should show the provided output


### Expected behaviour

for the podman.socket service to replace the /var/run/docker.sock file with a symlink to its own socket maintaining docker cli/docker compose functionality

### Screenshots

_No response_

### Relevant log output

```console
journalctl -u podman.socket
Aug 14 09:57:12 nixos systemd[1]: podman.socket: Failed to create symlink /run/podman/podman.sock → /run/docker.sock, ignoring: File exists
Aug 14 09:57:12 nixos systemd[1]: Starting Podman API Socket...
Aug 14 09:57:12 nixos systemd[1]: Listening on Podman API Socket.




sudo docker ps
Cannot connect to the Docker daemon at unix:///var/run/docker.sock. Is the docker daemon running?

sudo podman ps
CONTAINER ID  IMAGE       COMMAND     CREATED     STATUS      PORTS       NAMES
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.79, NixOS, 25.05 (Warbler), 25.05.807027.3ff0e34b1383`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/gg344cnr9d46w26d1mz6fp9q2xglhsab-nixos-24.11.714876.5d7db4668d7a/nixos`





### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/433630
