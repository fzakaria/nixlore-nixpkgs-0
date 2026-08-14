From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waypipe
Date: Fri, 14 Aug 2026 06:20:45 +0000
Message-ID: <552542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552542
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build github:NixOS/nixpkgs/nixos-unstable#waypipe

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/341912677

### Relevant log output

```console
error[E0609]: no field `queue_family_encode_index` on type `&mut AVVulkanDeviceContext`
   --> src/video.rs:670:13
    |
670 |         ctx.queue_family_encode_index = ctx.queue_family_comp_index;
    |             ^^^^^^^^^^^^^^^^^^^^^^^^^ unknown field

error[E0609]: no field `nb_encode_queues` on type `&mut AVVulkanDeviceContext`
   --> src/video.rs:673:13
    |
673 |         ctx.nb_encode_queues = 1;
    |             ^^^^^^^^^^^^^^^^ unknown field

error[E0609]: no field `nb_decode_queues` on type `&mut AVVulkanDeviceContext`
   --> src/video.rs:674:13
    |
674 |         ctx.nb_decode_queues = 1;
    |             ^^^^^^^^^^^^^^^^ unknown field

error: could not compile `waypipe` (bin "waypipe") due to 10 previous errors
```

### Additional context

Waypipe 0.11.0 references AVVulkanDeviceContext fields (queue_family_encode_index, nb_encode_queues, nb_decode_queues) that were deprecated in ffmpeg 7.1 and removed in ffmpeg 9.0 (currently in nixpkgs-unstable). See also: https://github.com/libsdl-org/SDL/issues/11428 for a similar issue in SDL.

This cascades to break system-path and the full NixOS system build for anyone with waypipe in their packages.



### System metadata

 - system: "x86_64-linux"
 - host os: Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.34.8
 - channels(root): "nixos-24.11"
 - nixpkgs: /nix/store/llgwlxshmy0ifvxh7f8wq53vk5x7vd13-source

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552542
