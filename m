From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Julia: withPackages causes type comparison to fail
Date: Fri, 10 Apr 2026 15:36:35 +0000
Message-ID: <508649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508649
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have in my nix config, this module:

```nix
{pkgs, ...}:
let
  myjulia = (pkgs.julia.withPackages [
    "Plots"
  ]);
in
{
  home.packages = [
    myjulia
  ];
}
```

 Now, I can start Julia, but when I go to plot something, a plot window does not open. However, if I call `gui()` or `plot(x,y, show=true)`, then a windows *does* open. I found out that the reason this occurs is because `Plots.PlotsDisplay()` does not get added to the `Base.Multimedia.displays` stack correctly. This is because the `Plot.__init__()` function checks where to add `Plots.PlotsDisplay()` using what boils down to the following comparsison:

```
display isa REPL.REPLDisplay
```

When I open a julia repl, `Base.Multimedia.displays` contains two elements, the second of which is a `REPL.REPLDisplay`. When I do this inside a repl with the above configuration, the comparison evaluates to false:

```
> nix-shell -p 'julia.withPackages [ "plots" ]'
julia> using REPL
julia> Base.Multimedia.displays[2] isa REPL.REPLDisplay
false
```

However, if I start a shell with just the `julia` package, the above comparison evaluates to true:

```
> nix run nixpkgs#julia
julia> using REPL
julia> Base.Multimedia.displays[2] isa REPL.REPLDisplay
true
```



### Steps to reproduce

1. Start a Julia repl that uses the `julia.withPackages` function
2. run `using REPL;Base.Multimedia.displays[2] isa REPL.REPLDisplay`
3. see that it evaluates to false (should be true)

### Expected behaviour

The results of the above comparison should be true, causing Plots to put its display callback in the right location, causing `display(plot(1, 2))` to actually open a window.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

➜ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251206.d9bc5c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/david/.config/nix/nix.conf:/nix/store/szi83wb1mfr3dz9sgi11rx9fv48a535d-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/david/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/david/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/david/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kg6pv5f01vj5w6k7scy2zfvnkcgbifcw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source`

### Notify maintainers


@thomasjm 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/508649
