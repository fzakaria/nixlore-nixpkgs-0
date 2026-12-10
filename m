From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xen: guests cannot reboot
Date: Thu, 10 Dec 2026 12:02:15 +0000
Message-ID: <600314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600314
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

After upgrading to NixOS 26.11, DomU guests on Xen cannot reboot properly on their own (e.g. SSH onto the guest and `reboot`). This is where it would go when doing so:

```
# xl list
Name                                        ID   Mem VCPUs	State	Time(s)
test                                         5  8192     1     ---sr-      10.7
```

And when using `xl destroy` on it:

```
# xl destroy 5
^C

# xl list
Name                                        ID   Mem VCPUs	State	Time(s)
(null)                                       5  8192     1     --psr-      10.7
```

`xl reboot` is also affected.

Power off is not affected, regardless of with `xl` or in-guest.

Before trapping into `---sr-`, `xl destroy` is possible and will forcefully stop+delete the guest while exit properly.

### Steps to reproduce

Just boot up a Xen-enabled 26.11 installation and boot a guest, and reboot it afterwards.

### Expected behaviour

Guest reboots properly with another new ID.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Hi team. @NixOS/xen-project 

I did a brief research and found that the issue is due to an upstream bug where `oxenstored` might be stuck waiting on a zero-sized body. It's fixed in v26.1.0 while we shipped Xen 4.22.0 along with v25.3.0.

I'll open a PR shortly to bump `oxenstored` to v26.1.0 which I tested and can make sure that it fixes the issue cleanly. Meanwhile, do you think we should do the same to 26.11 by backporting the bumping commit, or only backport the upstream fix to v25.3.0?

For v25.3.0, this also works:

```nix
(fetchpatch {
  url = "https://github.com/xapi-project/oxenstored/commit/7b014cb7873efa6fb8e5c7067796e5fed2e757f3.patch";
  hash = "sha256-47eoUtTOslWWSROx5p5zscxVcm8b/48YARhHR/zPw+Q=";
})
```

Also, do we have a reason to stay at 25.3.0?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `not found`

### Notify maintainers

@NixOS/xen-project 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600314
