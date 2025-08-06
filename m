From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Wed, 06 Aug 2025 18:15:57 +0000
Message-ID: <431450.rc2257932168@nixpkgs.nixlore.dev>
In-Reply-To: <431450.patch.79748defd7b7@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev> <431450.patch.79748defd7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#discussion_r2257932168
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
> @@ -0,0 +1,61 @@
> [...]
> +    mkOption
> +    mkOptionType
> +    types
> +    ;
> +
> +  maintainer = mkOptionType {
> +    name = "maintainer";
> +    check = email: lib.elem email (lib.attrValues lib.maintainers);

This is already hinted at in your PR description, but having the `check` function tightly coupled to `lib.maintainers` means this option-type isn't useful to projects that have their own `maintainers` set.

Perhaps this should be designed similarly to `mkPackageOption`, such that it takes a `maintainers` set as a function argument?

EDIT: as you already implied, this can also be tackled later in another PR.
