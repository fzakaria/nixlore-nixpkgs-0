From: "MarcelRobitaille" <MarcelRobitaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: interception-tools: Cannot specify package in option
Date: Fri, 10 Oct 2025 02:22:40 +0000
Message-ID: <450529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450529
X-GitHub-Login: MarcelRobitaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The option `services.interception-tools` does not accept the option `package`. Thanks to #449861, interception-tools works again in unstable, but not in stable. Therefore, I am trying to use the unstable version. I'm still pretty new to nix, so forgive me if I'm saying something wrong, but a pattern I have seen is that such options accept a package, so I could do
```nix
  services.interception-tools = {
    enable = true;
    package = unstable.interception-tools;
    plugins = [unstable.interception-tools-plugins.caps2esc];
}
```
### Steps to reproduce
```nix
  services.interception-tools = {
    enable = true;
    plugins = [unstable.interception-tools-plugins.caps2esc];
}
```
^ Fails until  #449861 is stable

### Expected behaviour

I can specify package = unstable.interception-tools; and everything worls

### Screenshots

_No response_

### Relevant log output
```console
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.


-- Configuring incomplete, errors occurred!
Running phase: unpackPhase
error: Cannot build '/nix/store/d77hxwpkfr2nwi5z721pxa3nasik2w1j-interception-tools-0.6.8.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8r0q65zcvmrgzddsf6z5a62mfghpgfhm-interception-tools-0.6.8
error: Cannot build '/nix/store/22s7gpz0fgp7hqi8w4kj0yjdf72ww5sa-unit-interception-tools.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5rh8j14ymg1w7idw1y0dx8v9z83bcffa-unit-interception-tools.service
error: Cannot build '/nix/store/2ji6nhw5xm4914sfz0kahd23n4bblgi9-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/62q3900bxkcw313pxl8nkr7fzai6ywql-system-units
error: Cannot build '/nix/store/1yqy2qc45804wf5dn53rmqcrl3v54kh8-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m11pzl3m9mhqxjlipg4ww38i5hvwb9kd-etc
error: Cannot build '/nix/store/ggr7fan3ddmrd6nrmqnbv88h7b52w8a6-nixos-system-Hermes2-25.11pre873798.c9b6fb798541.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/niifz8z5d59qlksq2h8s3bmlgf2q4ns9-nixos-system-Hermes2-25.11pre873798.c9b6fb798541
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.11 (Xantusia), 25.11pre873798.c9b6fb798541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/wbsaxnpxlhlnz7vb49sxyd1s4jcxyphi-nixos/nixos`

### Notify maintainers

@vyp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450529
