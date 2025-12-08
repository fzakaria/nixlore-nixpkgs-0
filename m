From: "rgruening" <rgruening@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vmware-image: diskSize is ignored
Date: Mon, 08 Dec 2025 15:10:34 +0000
Message-ID: <469013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469013
X-GitHub-Login: rgruening
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

[virtualisation.diskSize](https://search.nixos.org/options?channel=25.11&query=diskSize) is ignored when using the vmware image generation. Its always falling back to auto size.

In the code, the option [baseImageSize](https://github.com/NixOS/nixpkgs/blob/5803bdb9fcacad00890d87f33f4e983d53c29628/nixos/modules/virtualisation/vmware-image.nix#L81) is used but that seems to be the remains of a refactor.

### Steps to reproduce

configuration.nix with:

```nix
virtualisation = {
  diskSize = 102400;
};
```

`nixos-rebuild build-image --flake .#vm --image-variant vmware`

### Expected behaviour

The resulting disk image should be as big as specified in the nixOS option.

### Screenshots

_No response_

### Relevant log output

```console
nixos-vmware-vmware> Automatic disk size...
nixos-vmware-vmware>   Closure space use: 4165685248 bytes
nixos-vmware-vmware>   fudge: 216615632 bytes
nixos-vmware-vmware>   Filesystem size needed: 4382302208 bytes
nixos-vmware-vmware>   Additional space: 806372352 bytes
nixos-vmware-vmware>   Disk image size: 5189402624 bytes
nixos-vmware-vmware> Model:  (file)
nixos-vmware-vmware> Disk /build/nixos.raw: 5189MB
nixos-vmware-vmware> Sector size (logical/physical): 512B/512B
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251202.1aab892`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/nkr0b18rq2fm67mxv5w26sf03p2bbxqb-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469013
