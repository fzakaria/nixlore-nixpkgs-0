From: "rzmapp" <rzmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: container: (apple) `container machine create` failure (shebang change leaking into guest)
Date: Tue, 28 Jul 2026 20:12:58 +0000
Message-ID: <546810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546810
X-GitHub-Login: rzmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

It's about (apple) `container` package installed via `nix-darwin`.  The usual stuff with containers (aka docker) works, but the `machine` set of functionalities don't. 

```
$ launchctl list |grep apple.container
43665	0	com.apple.container.container-network-vmnet.default
43670	0	com.apple.container.container-core-images
43657	0	com.apple.container.apiserver
1052	0	com.apple.containermanagerd
43669	0	com.apple.container.machine-apiserver

$ container system status
FIELD              VALUE
status             running
appRoot            /Users/.../Library/Application Support/com.apple.container/
installRoot        /nix/store/c4f9g8ygn2gjpwblzr6rg9pvps0b8ji0-container-1.1.0/
logRoot            
apiserver.version  container-apiserver version 1.1.0 (build: release, commit: 5973b9c)
apiserver.commit   5973b9cc626a3e7a499bb316a958237ebe14e2ed
apiserver.build    release
apiserver.appName  container-apiserver

$ container machine create -n test-1  alpine:latest
Error: failed to boot container machine (cause: "internalError: "failed to start process test-1-128a2f in container test-1-128a2f 
(cause: "internalError: "failed to start process 
(cause: "internalError: "startProcess: failed to start process: 
internalError: "vmexec error: 
internalError: "failed to exec [/sbin.machine/init] Error Domain=NSPOSIXErrorDomain Code=2 "No such file or directory""""")"")"")
```

`container system logs` doesn't help much, since these are most about same error message.

The problem is in `~/Library/Application\ Support/com.apple.container/plugin-state/machine-apiserver/machines/test-1/sbin.machine/init` (and in guest as /sbin.machine/init), and the origin in `/nix/store/c4f9g8ygn2gjpwblzr6rg9pvps0b8ji0-container-1.1.0/libexec/container/plugins/machine-apiserver/resources/init`. They all have shebang with nix store path `#!/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin/sh`. The problem is that it should run inside guest Linux VM, which won't understand nix store path. The similar problem is in `/sbin.machine/create-user.sh`.

Workaround:
```
    nixpkgs.overlays = [
      (final: prev: {
        container = prev.container.overrideAttrs { dontPatchShebangs = true; };
      })
    ];
```
This does leave `bin/uninstall-container.sh` and `bin/update-container.sh` shebang unpatched, but not critical here.


### Steps to reproduce

```
  environment.systemPackages = with pkgs; [
    container # apple container
  ];
```
```
$ container system start 
$ container machine create -n test-1  alpine:latest
Error: failed to boot container machine ...
```

### Expected behaviour

Creating VM should work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"darwin, nixpkgs"`
 - nixpkgs: `/nix/store/xz0s8adll89vp28hxrq0h9rn2cbn5a02-nixpkgs/nixpkgs`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@xiaoxiangmoe 
@Br1ght0ne 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546810
