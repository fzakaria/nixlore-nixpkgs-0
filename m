From: "NAXLAB" <NAXLAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasticity: Niri cannot manage window due to XWayland fallback caused by a missing runtime dlopen() path for libEGL.so.1
Date: Thu, 17 Sep 2026 03:56:30 +0000
Message-ID: <564093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564093
X-GitHub-Login: NAXLAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using Niri window manager, plasticity opens and works, but does not respond to resize, move, maximize, restore etc commands. 

The following error appears to be the issue: 
`ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1`

An overlay with the correct path appears to fix the problem completely:

`        #Plasticity
        {
          nixpkgs.overlays = [
            (final: prev: {
              plasticity = prev.plasticity.overrideAttrs (old: {
                nativeBuildInputs = (old.nativeBuildInputs or []) ++ [ final.makeWrapper ];
                postFixup = (old.postFixup or "") + ''
                  wrapProgram $out/bin/Plasticity \
                    --add-flags "--ozone-platform=wayland" \
                    --prefix LD_LIBRARY_PATH : "${final.libglvnd}/lib"
                '';
              });
            })
          ];
      }`

I'm not experienced with this sort of stuff, so I'm hoping the maintainer will know if its possible to integrate this fix into the package itself, making it easier for designers like myself to use this software on our chosen desktop environments. (I also don't know how to make the code block format correctly I'm sorry!)

THANK YOU :) 



### Steps to reproduce

1. Install plasticity via nixpgs
2. run plasticity in Niri
3. attempt to resize, move, maximize, or restore the application window

### Expected behaviour

I expected the window to respond to the aforementioned interactions.  

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.5, NixOS, 26.11 (Zokor), 26.11.20260913.ef34387`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/hhfnpma32czw4h3bqpag8dciax0bcmar-source`

### Notify maintainers

@imadnyc 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/564093
