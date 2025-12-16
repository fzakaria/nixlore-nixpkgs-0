From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitea-actions-runner: Doesn't start due to a permission issue with the docker socket
Date: Tue, 16 Dec 2025 21:08:22 +0000
Message-ID: <471460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471460
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The service doesn't start

### Steps to reproduce

```nix
virtualisation.docker = {
  enable = true;
};
                                                                                           
services.gitea-actions-runner = {
  package = pkgs.forgejo-runner;
  instances.default = {
    enable = true;
    name = "builder";
    url = "urlhere";
    tokenFile = config.sops.templates."forgejoRunnerToken.env".path;
    labels = [
      "ubuntu-latest:docker://gitea/runner-images:ubuntu-latest"
    ];
  };
};
```

### Expected behaviour

should start

### Screenshots

_No response_

### Relevant log output

```console
systemd[1]: Starting Gitea Actions Runner...
systemd[1]: Started Gitea Actions Runner.
act_runner[48479]: time="2025-12-16T20:55:36Z" level=info msg="Starting runner daemon"
act_runner[48479]: Error: cannot ping the docker daemon. is it running? permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Head "http://%2Fvar%2Frun%2Fdocker.sock/_ping": dial unix /var/run/docker.sock: connect: permission denied
systemd[1]: gitea-runner-default.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: gitea-runner-default.service: Failed with result 'exit-code'.
sshd-session[47965]: Connection closed by 101.47.142.105 port 52694 [preauth]
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471460
