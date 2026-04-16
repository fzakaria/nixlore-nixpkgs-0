From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.sources.sourceByGlobs: init function
Date: Thu, 16 Apr 2026 23:36:38 +0000
Message-ID: <462272.rc3096996543@nixpkgs.nixlore.dev>
In-Reply-To: <462272.patch.01bdc186ae9b@nixpkgs.nixlore.dev>
References: <462272@nixpkgs.nixlore.dev> <462272.patch.01bdc186ae9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462272#discussion_r3096996543
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -507,6 +514,107 @@ let
> [...]
> +    src = sourceByGlobs ./my-subproject ["*.py" ]
> +    ```
> +
> +    :::
> +  */
> +  sourceByGlobs =
> +    let
> +      splitPath = path: filter isString (split "\/" path);

I guess just "/" would be more convenient for users.
Do we need to escape? Not entirely familiar with the regex engines, we could substitute into "\\/" if the source filtering needs it. What do you think?
