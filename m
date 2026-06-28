From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linphonePackages.linphone-desktop: runtime failure due to missing libSM.so.6 / libICE.so.6
Date: Sun, 28 Jun 2026 13:26:27 +0000
Message-ID: <536301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536301
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`linphonePackages.linphone-desktop` builds, but the binary fails immediately at runtime because `libSM.so.6` and `libICE.so.6` are missing from the closure.

### Steps to reproduce

```bash
nix run nixpkgs#linphone
```

### Expected behaviour

Error:
```
.../bin/linphone: error while loading shared libraries: libSM.so.6: cannot open shared object file
```

ldd "$out/bin/..linphone-wrapped-wrapped" shows both libSM.so.6 and libICE.so.6 as missing.

Local fix was to add libice and libsm to linphonePackages.mediastreamer2.propagatedBuildInputs, which makes
linphone-desktop start normally again.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.1.1-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536301
