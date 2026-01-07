From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.replaceElemAt: init
Date: Wed, 07 Jan 2026 15:39:08 +0000
Message-ID: <477775.rc2668965798@nixpkgs.nixlore.dev>
In-Reply-To: <477775.patch.0445cc8aab8d@nixpkgs.nixlore.dev>
References: <477775@nixpkgs.nixlore.dev> <477775.patch.0445cc8aab8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477775#discussion_r2668965798
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -2019,4 +2019,39 @@ rec {
> [...]
> +    => ["a" 2 3]
> +    ```
> +
> +    :::
> +  */
> +  replaceElemAt =
> +    list: idx: newElem:
> +    lib.imap0 (i: oldElem: if i == idx then newElem else oldElem) list;

We can optimize this further

`list: idx: newElem: genList (i: if i == idx then newElem else elemAt list i) (length list);`

We should also check that `idx` is not out of bound

`idx >= 0 && idx < length list`

This is constant time very cheap, but catches errors early.
