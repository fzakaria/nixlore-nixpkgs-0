From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Wed, 30 Jul 2025 13:50:33 +0000
Message-ID: <428293.rc2242758590@nixpkgs.nixlore.dev>
In-Reply-To: <428293.rc2231421871@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.rc2231421871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2242758590
X-GitHub-Login: roberth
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

Not sure then.

> fileset library is not that performant anyways

Ok. As an evaluation-time thing, they do need to be evaluated over and over. That could be problem if a project has many files.
Do you think the library could be improved in this regard? Or should we develop primops, like a native fileset type?

Anyway, let's not block on this and keep it simple for now.
