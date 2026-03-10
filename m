From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/virtualisation/docker-rootless.nix: Docker fails to start in rootless mode
Date: Tue, 10 Mar 2026 20:53:44 +0000
Message-ID: <498639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498639
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Docker fails to start in rootless mode, both on user login and later on manual execution of `systemctl --user start docker.service`.

I have provided the relevant `journalctl` logs from the attempted start of the service to the end.

The log that caught my attention is as follows:
```
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: [rootlesskit:parent] error: failed to setup UID/GID map: failed to compute uid/gid map: No subuid ranges found for user 60578 ("gdm-greeter")
```

### Steps to reproduce

Configuration:
```nix
{
  # Not sure about relevancy.
  services.displayManager.gdm.enable = true;

  virtualisation.docker = {
    enable = true;

    rootless = {
      enable = true;

      setSocketVariable = true;
    };

    storageDriver = "overlay2";
  };
}
```

Step 1. Run `docker images`.
Step 2. Observe error log (where user ID is the one of the active user instead of 1000):
```
failed to connect to the docker API at unix:///run/user/1000/docker.sock; check if the path is correct and if the daemon is running: dial unix /run/user/1000/docker.sock: connect: no such file or directory
```
Step 3: Observe error code is non-zero.

### Expected behaviour

Observe error code zero when running `docker images`.

### Screenshots

_No response_

### Relevant log output

```console
Mar 10 22:20:14 stellaris systemd[11536]: Starting Docker Application Container Engine (Rootless)...
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + case "$1" in
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -w /run/user/60578 ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -d /run/gdm/home/gdm-greeter ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + rootlesskit=
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + for f in docker-rootlesskit rootlesskit
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + command -v docker-rootlesskit
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + for f in docker-rootlesskit rootlesskit
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + command -v rootlesskit
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + rootlesskit=rootlesskit
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + break
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z rootlesskit ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + : /run/user/60578/dockerd-rootless
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + : ''
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + : ''
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + : ''
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + : auto
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + : auto
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + : ''
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + net=
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + port_driver=
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + mtu=
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z '' ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + command -v slirp4netns
Mar 10 22:20:14 stellaris dockerd-rootless[11868]: + slirp4netns --help
Mar 10 22:20:14 stellaris dockerd-rootless[11869]: + grep -qw -- --netns-type
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + net=slirp4netns
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z slirp4netns ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z slirp4netns ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z slirp4netns ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' slirp4netns = host ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z '' ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' slirp4netns = slirp4netns -o slirp4netns = pasta ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + mtu=65520
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z '' ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' slirp4netns = pasta ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + port_driver=builtin
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + host_loopback=--disable-host-loopback
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' '' = false ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + dockerd=dockerd
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' -z '' ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + _DOCKERD_ROOTLESS_CHILD=1
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + export _DOCKERD_ROOTLESS_CHILD
Mar 10 22:20:14 stellaris dockerd-rootless[11870]: ++ id -u
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + '[' 60578 = 0 ']'
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + command -v selinuxenabled
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: + exec rootlesskit --state-dir=/run/user/60578/dockerd-rootless --net=slirp4netns --mtu=65520 --slirp4netns-sandbox=auto --slirp4netns-seccomp=auto --disable-host-loopback --port-driver=builtin --copy-up=/etc --copy-up=/run --propagation=rslave /nix/store/iarcrhvmxrk4hfqqhy9di2kagb2rjwji-moby-29.2.1/libexec/docker/dockerd-rootless.sh --config-file=/nix/store/0xkbh7x5p6vxvq8bax5kazn4pdhsr7bc-daemon.json
Mar 10 22:20:14 stellaris dockerd-rootless[11867]: [rootlesskit:parent] error: failed to setup UID/GID map: failed to compute uid/gid map: No subuid ranges found for user 60578 ("gdm-greeter")
Mar 10 22:20:14 stellaris systemd[11536]: docker.service: Main process exited, code=exited, status=1/FAILURE
Mar 10 22:20:14 stellaris systemd[11536]: docker.service: Killing process 11879 (exe) with signal SIGKILL.
Mar 10 22:20:14 stellaris systemd[11536]: docker.service: Failed with result 'exit-code'.
Mar 10 22:20:14 stellaris systemd[11536]: Failed to start Docker Application Container Engine (Rootless).
```

### Additional context

This issue exists in 25.11 too.
Also, I am using GDM as display manager.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.16, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`

### Notify maintainers

As there is no list of maintainers, I'm tagging the people who worked on it last year. Apologies if you're no longer maintaining it!

@pyrox0 @ereslibre @SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/498639
