From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Mon, 28 Jul 2025 09:28:47 +0000
Message-ID: <428293.rc2235555555@nixpkgs.nixlore.dev>
In-Reply-To: <428293.rc2231421871@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.rc2231421871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2235555555
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -1012,4 +1013,49 @@ in
> [...]
> +
> +    isFileset 1
> +    => false
> +    ```
> +
> +    :::
> +  */
> +  isFileset = x: (_coerceResult "" x).success;

Hum, I'm unsure what would be the way to achieve this. I'm thinking of reworking `_coerceResult` to `_coerceGeneric` or something that gets the `ok` and `error` functions as arguments, and instantiate `_coerce` where `ok = id` and `error = throw` and `isFileset` where `ok = _: true` and `error = _: false`. Is that what you had in mind? Am I missing a cleaner solution?
