From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 30 Jul 2026 17:37:04 +0000
Message-ID: <536489.rc3684930177@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511222798@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511222798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3684930177
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
> @@ -0,0 +1,13 @@
> [...]
> +}:
> +
> +lib.makeScope newScope (
> +  self:
> +  lib.recurseIntoAttrs {
> +    inherit openscad buildOpenSCADPackage;
> +  }
> +)

> I clearly need a lesson or two on creating new package sets, do you know of a resource where I could learn more so I'm not bothering you with these mistakes? (other than reading source code)

Unfortunately, the correct way to define a package set in Nixpkgs -- in terms of overridability and cross-compatibility -- does not exist yet.
`lib.makeScopeWithSplicing'` currently relies on global `pkgs` (specifically, the top-level splice overlay) to provide `otherSplices`, which is not overridable with `overrideScope`.
Some people attempted to address this issue with core infra refactoring (like my draft PR #544225), and some people propose that we drop splicing as a whole and explore cleaner alternatives.

Nevertheless, as cross-building is currently not a concern for `openscadPackages`, understanding the concept and implementation of fixed-points, extensions, and scopes should be sufficient.

Try to read these function and their documentation, and experiment with the examples in `nix repl`:
- Fixed-points and extensions:
  - `lib.fix`, `lib.extends` and `lib.makeExtensible` in `lib/fixed-points.nix`
- Scopes:
  - `lib.callPackageWith` and `lib.makeScope` in `lib/customisation.nix`
