From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuke-references: replace perl with sed, add tests and documentation
Date: Sat, 29 Aug 2026 14:44:05 +0000
Message-ID: <549486.rc3886860180@nixpkgs.nixlore.dev>
In-Reply-To: <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev> <549486.patch.e6356e1c28f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486#discussion_r3886860180
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -103,3 +103,61 @@ replaceVarsWith {
> [...]
> +
> +`nuke-refs [-e <path>]... file...` replaces unwanted references in each `file` in place.
> +Pass one or more `-e path` arguments to keep certain store paths from being replaced.
> +
> +::: {.note}
> +`nuke-refs` replaces the 32-character hash of each store path with `eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee` and keeps the rest of the path.
> +
> +`-e` only matches on the hash, not the derivation name.

I think this can be dropped as well. We already said it replaces the hash-portion. Who assumed it replaces the name?
