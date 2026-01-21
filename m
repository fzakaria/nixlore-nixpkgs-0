From: "AiroPi" <AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openrgb: dynamic linking to libnvidia-api.so is not working by default
Date: Wed, 21 Jan 2026 10:50:45 +0000
Message-ID: <482240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482240
X-GitHub-Login: AiroPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

To control NVIDIA Found Edition leds, openRGB talks with the library "libnvidia-api.so".
In the source code, this library is dynamically linked using `dlopen`:
https://gitlab.com/CalcProgrammer1/OpenRGB/-/blob/release_candidate_1.0rc2/dependencies/NVFC/nvapi.cpp?ref_type=tags#L333

```cpp
        if (!nvapi) nvapi = dlopen("libnvidia-api.so.1", RTLD_LAZY);
        if (!nvapi) nvapi = dlopen("libnvidia-api.so", RTLD_LAZY);
        if (!nvapi) {
            // NVIDIA Driver is not installed
            //Log::write("failed to load libnvidia-api.so, NVIDIA Driver is not installed");
            return -1;
        }
```

But, on Nix, `dlopen` doesn't work since the `libnvidia-api.so` library is not in a standard FHS location.
It is present inside `/run/opengl-driver/lib`.

I tested (in an unsafe / impure way) with:
```
LD_LIBRARY_PATH=/run/opengl-driver/lib openrgb
```
With this, it works (the library is loaded and the card is detected).

I am not sure how to fix this, since the dependency is optional (can't be included as a pure dependency for everyone).
The library comes with NVIDIA drivers:
```
ls /run/opengl-driver/lib -l | grep libnvidia-api
lrwxrwxrwx 1 root root   92 janv.  1  1970 libnvidia-api.so -> /nix/store/vzlw3i3wkq1ilv6rsjw1pkrmryr4fvll-nvidia-x11-590.48.01-6.18.4/lib/libnvidia-api.so
lrwxrwxrwx 1 root root   94 janv.  1  1970 libnvidia-api.so.1 -> /nix/store/vzlw3i3wkq1ilv6rsjw1pkrmryr4fvll-nvidia-x11-590.48.01-6.18.4/lib/libnvidia-api.so.1
```

I am willing to contribute to nixpkgs, but I don't know how to fix this "correctly".

Link to openrgb nixpkgs:
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/op/openrgb/package.nix



### Steps to reproduce

Install openrgb from nixpkgs, on a system with a NVIDIA graphic card and the drivers installed.

### Expected behaviour

Nvidia card should be detected using `libnvidia-api.so` library

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Card is detected when using ("dangerous" & impure) : `LD_LIBRARY_PATH=/run/opengl-driver/lib openrgb`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4-zen1, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`

### Notify maintainers

@JohnRTitor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482240
