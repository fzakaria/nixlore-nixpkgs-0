From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plover: provide `wrapPloverExes` and `withPlugins`
Date: Thu, 06 Aug 2026 14:56:51 +0000
Message-ID: <518828.r4876015476@nixpkgs.nixlore.dev>
In-Reply-To: <518828@nixpkgs.nixlore.dev>
References: <518828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828#pullrequestreview-4876015476
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome improvements! Looks like the right direction.

Let me note some early review.

---

This is an existing issue, but `qtsvg` would be necessary, because it's lacking icons on macOS:

https://github.com/user-attachments/assets/2d851d80-3d70-4986-bab8-fa3a0698709a

---

Here's some quick review by Claude Code (I'm sorry, but expect hallucinations):

Claude Code review
### `pkgs/development/python-modules/plover/wrap-plover-exes.nix`

**1. The desktop entry is lost.** `5.nix` installs `share/applications/plover.desktop`, and switching from `plover` to `plover.withPlugins (…)` silently drops the app launcher entry.

**2. `removeAttrs plover.meta [...]` doesn't do what it looks like.** `plover.meta` isn't just the block written in `5.nix` — stdenv adds computed fields to it, so the wrapper inherits two it shouldn't:

- `name` — the wrapper reports `python3.14-plover-5.4.0` to `nix search` / `nix-env -q` / `nix profile`, instead of its own name.
- `isBuildPythonPackage` — read by `pkgs/top-level/release-python.nix` to pick Hydra's Python jobset, and this isn't a Python package.

Listing what you want is both shorter and immune to `meta` gaining new computed fields later:
```nix
meta = {
  inherit (plover.meta)
    broken # plover_4 marks this on darwin
    description
    homepage
    license
    maintainers
    platforms
    ;
  mainProgram = "plover";
};
```
**3. Nits.** `pname = "plover-with-plugins"` reads better and matches `withPlugins`.

`makeWrapper` with zero arguments generates a script that only execs the target:
```sh
exec "/nix/store/…-python3-env/bin/plover" "$@"
```
Symlinking does the same thing — drop `makeWrapper`.

> c.f. certbot/default.nix:
>
> https://github.com/NixOS/nixpkgs/blob/dd022b664aa382c5e9df35621b87968fc5fef0bd/pkgs/development/python-modules/certbot/default.nix#L82-L98

### `pkgs/by-name/pl/plover/package.nix`

**4. `withPlugins` ignores `python3Packages`.** `callPackage ./with-plugins.nix { }` fills `python3` from the top level, not from the package set `plover` was built against. So:
```nix
(plover.override { python3Packages = python312Packages; }).withPlugins (ps: [ ps.plover-lapwing-aio ])
```
gives a 3.12 `plover` but a 3.14 `withPlugins` — two Plovers in the closure, with the plugins on the one you didn't ask for. Fix:
```nix
withPlugins = callPackage ./with-plugins.nix { python3 = python3Packages.python; };
```
**5. The doc comment isn't valid Nix.** `python3.plover` → `python3.pkgs.plover`, `withPlugins` → `withPackages`, and the missing parens make it a two-argument application:
```nix
python3.pkgs.plover.wrapPloverExes (python3.withPackages (ps: [ ps.plover ] ++ selectPackages ps))
```
`5.nix` also says `python3.withPackage` (singular).

**6. `tests` merge order is inverted.** `{ plover-with-lapwing = …; } // previousAttrs.passthru.tests or { }` lets pre-existing tests shadow the new one — the usual order is `previousAttrs.passthru.tests or { } // { … }`.
