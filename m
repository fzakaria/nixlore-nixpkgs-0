From: "dmizelle" <dmizelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lima: 2.1.4 (aarch64-darwin) Fails to Build on Tahoe 26.2
Date: Fri, 10 Jul 2026 16:35:31 +0000
Message-ID: <540426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540426
X-GitHub-Login: dmizelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Fails to build on `NixOS/nixpkgs` commit `a62e6edd6d5e1fa0329b8653c801147986f8d446` and `nix-darwin` commit `d5bd9cd77aea4c0a8f49e7fd85545671a208ed15`



### Steps to reproduce

Using home-manager here.

```nix
{ pkgs, ... }: {
  home = {
    packages = with pkgs; [
      colima
    ];
  };
}
```

### Expected behaviour

The package should build successfully.

### Screenshots

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gdg61w73z5z1vx4bgyrvz9x74f23nhfz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
rm -rf _output
CGO_ENABLED=1 GOOS="darwin" GOARCH="arm64" CC="cc" go build -ldflags="-s=true -w=true -X github.com/lima-vm/lima/v2/pkg/version.Version=v2.1.4" -tags '' -o _output/bin/limactl ./cmd/limactl
# github.com/lima-vm/lima/v2/cmd/limactl
/nix/store/38idfbqyw3p8xaslv6bnrig62pj7qy6i-go-1.26.4/share/go/pkg/tool/darwin_arm64/link: running cc failed: exit status 1
/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc -arch arm64 -Wl,-S -Wl,-x -o $WORK/b001/exe/a.out -Qunused-arguments /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/go.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000000.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000001.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000002.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000003.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000004.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000005.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000006.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000007.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000008.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000009.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000010.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000011.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000012.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000013.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000014.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000015.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000016.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000017.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000018.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000019.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000020.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000021.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000022.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000023.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000024.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000025.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000026.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000027.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000028.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000029.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000030.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000031.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000032.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000033.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000034.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000035.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000036.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000037.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000038.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000039.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000040.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000041.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000042.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000043.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000044.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000045.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000046.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000047.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000048.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000049.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000050.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000051.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000052.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000053.o /nix/var/nix/builds/nix-16811-3649878900/go-link-882816226/000054.o -O2 -g -framework CoreServices -lresolv -O2 -g -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -lobjc -framework Foundation -framework Virtualization -framework Cocoa -lobjc -framework Foundation -framework Virtualization -lobjc -O2 -g -framework CoreFoundation -O2 -g -lobjc -framework Foundation -framework CoreFoundation -framework Security
/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 34091 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
clang: error: linker command failed with exit code 133 (use -v to see invocation)

make: *** [Makefile:307: _output/bin/limactl
```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/08x8hbjrxd72wc9vihrcq83lmclbkxn6-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@aaschmid @tricktron

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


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
GitHub: https://github.com/NixOS/nixpkgs/issues/540426
