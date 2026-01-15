From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generic nixos/repart-verity options
Date: Thu, 15 Jan 2026 10:31:18 +0000
Message-ID: <480331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480331
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the proposed module

There currently exists `repart.verityStore` options provided by `nixos/modules/image/repart-verity-store.nix` that are intended for configuring dm-verity with systemd-repart images. It seems there is also ongoing work in #431027 to replace the use of `systemd-veritysetup-generator` with `nix-store-veritysetup-generator`.

Currently, the `repart.verityStore` option is the only supported way to set up dm-verity for an appliance system without plumbing/vendoring the 3 stage intermediate image -> uki -> finalImage part yourself. It would be useful if there was a way of exposing this logic without it being tied to mounting an immutable /nix/store partition. For example, the case I ran into this was with an immutable instead of tmpfs root partition that contains the nix store:

```nix
image.repart.partitions = {
  store = {
    storePaths = [ config.system.build.toplevel ];
    nixStorePrefix = "/nix/store";
    repartConfig.Format = "erofs";
  };
};
```

In this case, it would be useful to run `systemd-veritysetup-generator` and configure the kernel command line args to work with a roothash, instead of the usrhash `/usr/nix/store` hack that `repart-verity-store` currently uses.

What is the best way to go about solving this? One possible interface for this would just be two mutually exclusive repart modules (`repart.verityStore` and `repart.verityRoot`) that share building logic, but use `systemd-veritysetup-generator` and `nix-store-veritysetup-generator`, respectively? I can't really think of other configurations that would be valid on an image based nixos system, but perhaps there's a better approach?

### Additional context

Although I haven't contributed to nixpkgs before, I am willing to implement and maintain anything that is needed. This issue is mainly for feedback, since I don't know how to approach this or what would be accepted.

### Notify maintainers

@nikstur
@WilliButz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480331
