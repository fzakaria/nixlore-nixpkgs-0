From: "Trolus55" <Trolus55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: faugus-launcher: Steam shortcuts use the .wrapped binary path
Date: Tue, 02 Jun 2026 00:31:51 +0000
Message-ID: <526939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526939
X-GitHub-Login: Trolus55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using faugus-launcher to add a game to Steam, the generated Steam shortcut points to the ( /nix/store/.../bin/.faugus-run-wrapped) instead of the executable wrapper (faugus-run). Steam executes the .wrapped script, it bypasses the Nix environment wrapper, causing the launch to fail.

### Steps to reproduce

- Install faugus-launcher.

- Add a game to Steam via the launcher.

- Open Steam and check the "Target" path in the shortcut's properties.

- See that the path points to .faugus-run-wrapped

### Expected behaviour

When I add a game to Steam, I expect it to actually launch. The shortcut that gets added to Steam should point to the faugus-run path, without the dot and the -wrapped part.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I asked LLM if i can overwrite the package but it just outputs overrides that don't work, for example:

(faugus-launcher.overrideAttrs (oldAttrs: {
  postFixup = (oldAttrs.postFixup or "") + ''
    for file in $out/bin/.faugus-*-wrapped; do
      if [ -f "$file" ]; then
        sed -i '2i import sys; sys.argv[0] = sys.argv[0].replace("-wrapped", "").replace("/.", "/"); __file__ = __file__.replace("-wrapped", "").replace("/.", "/")' "$file"
      fi
    done
  '';
}))

I didn't see anything mentioned anywhere so I hope that's not some issue with my setup

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-zen1, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@RoGreat 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526939
