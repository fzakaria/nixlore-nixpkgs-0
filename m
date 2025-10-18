From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: don't set `preBuild` or `patches` to null
Date: Sat, 18 Oct 2025 09:55:34 +0000
Message-ID: <452898.rc2441970509@nixpkgs.nixlore.dev>
In-Reply-To: <452898.rc2441795692@nixpkgs.nixlore.dev>
References: <452898@nixpkgs.nixlore.dev> <452898.rc2441795692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452898#discussion_r2441970509
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix

> IIRC, my motivation for or null pattern is to avoid unnecessary rebuilds. In other words, the .drv file does not change if we do not need to apply an override.

Ahh, I didn't realize that: I assumed that the `null` was actually ending up in `.attrs.json` and/or setting an environment variable to the empty string (that's what https://nix.dev/manual/nix/2.18/language/derivations#derivations says happens...), but I just tested and that's not the case (`.overrideAttrs { preBuild = null; }` does indeed not change the store hash, while `preBuild = ""` does).

[This](https://github.com/NixOS/nixpkgs/blob/ea4f36e630850c5946eb4ff1a50d9a734b6c2392/lib/derivations.nix#L175-L178) explains it (and that function does essentially what your original code was doing).

> your proposed approach causes infinite recursion.

...well, that's what I get for not testing it (whoops):

```
nix-repl> legacyPackages.x86_64-linux.emacsPackages.dap-mode
error:
       error: infinite recursion encountered
       at /nix/store/ls0g2dbm2bbsz2d0zkgk6vby1ih42pjy-source/pkgs/stdenv/generic/make-derivation.nix:84:22:
           83|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)
` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           84|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |                      ^
           85|       #              ^^^^
```

That's unfortunate: if we do the version check against `previousAttrs.version` it works, but that seems incorrect... (if someone uses `.overrideAttrs` to build a different version we want this check to respect that).

So either we unconditionally set these to strings/lists (causing some rebuilds) or we set them to null (better for nixpkgs itself but inconvenient for `overrideAttrs` outside of it).

I've updated the commit messages to clarify what the original code was doing.
