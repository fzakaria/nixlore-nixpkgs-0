From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Wed, 24 Jun 2026 21:29:12 +0000
Message-ID: <524523.rc3470435041@nixpkgs.nixlore.dev>
In-Reply-To: <524523.rc3470408422@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev> <524523.rc3470408422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#discussion_r3470435041
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -238,11 +234,14 @@ in
> [...]
> -    assert assertMsg (isPath path)
> -      "lib.path.append: The first argument is of type ${builtins.typeOf path}, but a path was expected";
> -    assert assertMsg (isValid subpath) ''
> -      lib.path.append: Second argument is not a valid subpath string:
> -          ${subpathInvalidReason subpath}'';
> +    assert
> +      (isPath path)
> +      || throw "lib.path.append: The first argument is of type ${builtins.typeOf path}, but a path was expected";

It's mainly a relic of previous usages. I can be less afraid of a diff on them.
