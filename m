From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.replaceElemAt: init
Date: Fri, 09 Jan 2026 08:44:38 +0000
Message-ID: <477775.rc2675335251@nixpkgs.nixlore.dev>
In-Reply-To: <477775.patch.0445cc8aab8d@nixpkgs.nixlore.dev>
References: <477775@nixpkgs.nixlore.dev> <477775.patch.0445cc8aab8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477775#discussion_r2675335251
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -2019,4 +2019,42 @@ rec {
> [...]
> +    ```nix
> +    lib.replaceElemAt` [1 2 3] 0 "a"
> +    => ["a" 2 3]
> +    ```
> +
> +    :::
> +  */
> +  replaceElemAt =

My recommendation would be to Abort on out of bounds idx.
This is done in other places in lib and follows the principle of least surprise.
