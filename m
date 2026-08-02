From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwarf-fortress: ignores configured tileset (and probably other configuration
Date: Sun, 02 Aug 2026 08:37:20 +0000
Message-ID: <548355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548355
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

dwarf-fortress  starts with the default acii tileset, rather than the one configured as `theme`, this includes ignoring the default "phoebus" tileset, which used to work out of the box in previous versions.

### Steps to reproduce

just build the vanilla `dwarf-fortress` package and run `dwarf-fortress`.

### Expected behaviour

Dwarf fortress should start with the "phoebus" tileset. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Looking at the `strace` output, it seems that Dwarf Fortress expects the init and art files in `~/.local/share/Bay 12 Games/Dwarf Fortress` directory, rather than `~/.local/share/df_linux` as the nix wrappers set up.

An additional problem is that phoebus doesn't seem to bu compatible with recent versions of Dwarf Fortress (https://github.com/DFgraphics/Phoebus/releases), I tried to set it up manually installing the init and art files into the new Dwarf Fortress directory. Some graphics change, but the result is mixed.

Choosing the highest documented Dwarf Fortress version worked as expected for me, but is several years old:

```
    dwarf-fortress = nixpkgs.dwarf-fortress-full.override {
      theme = "phoebus";
      enableDwarfTherapist = false;
      enableDFHack = false;
      enableStoneSense = false;
      dfVersion = "0.47.05";
    };
```

Unfortunately, I don't see an easy way out of this. "Phoebus" seems to be abandoned, and the graphics configuration of the newest versions has changed significantly. None of the themes available in nixpkgs that I tested seems to work nowadays.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/548355
