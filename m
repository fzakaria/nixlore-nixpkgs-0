From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: servo
Date: Tue, 02 Sep 2025 13:07:43 +0000
Message-ID: <439547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439547
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A servo

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305686760

### Relevant log output
```console
servo> error: implicit autoref creates a reference to the dereference of a raw pointer
servo>    --> components/script/dom/bindings/buffer_source.rs:854:17
servo>     |
servo> 854 |                 (*raw)[range.clone()].as_mut_ptr() as _,
servo>     |                 ^^---^^^^^^^^^^^^^^^^
servo>     |                   |
servo>     |                   this raw pointer has type `*mut std::boxed::Box<[u8]>`
servo>     |
servo>     = note: creating a reference requires the pointer target to be valid and imposes aliasing requirements
servo> note: autoref is being applied to this expression, resulting in: `&mut [u8]`
servo>    --> components/script/dom/bindings/buffer_source.rs:854:17
servo>     |
servo> 854 |                 (*raw)[range.clone()].as_mut_ptr() as _,
servo>     |                 ^^^^^^
servo>     = note: `#[deny(dangerous_implicit_autorefs)]` on by default
servo> help: try using a raw pointer method instead; or if this reference is intentional, make it explicit
servo>     |
servo> 854 |                 (&mut (*raw))[range.clone()].as_mut_ptr() as _,
servo>     |                 +++++       +
```
### Additional context

This is most likely caused because of incompatibility with Rust 1.89, and needs an update that includes https://github.com/servo/servo/commit/3225d199070a5c632e065357ea494b66289d668e.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250828.84c26d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/7qy3v9bgv8jjxxsq9k27ywl559sv2h26-source`

### Notify maintainers

@mweinelt @supinie

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439547
