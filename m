From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.sources.sourceByGlobs: init function
Date: Fri, 22 May 2026 09:11:32 +0000
Message-ID: <462272.rc3287270007@nixpkgs.nixlore.dev>
In-Reply-To: <462272.rc3096996543@nixpkgs.nixlore.dev>
References: <462272@nixpkgs.nixlore.dev> <462272.rc3096996543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462272#discussion_r3287270007
X-GitHub-Login: zimbatm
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

Both are valid in the current Nix regexp engine:
```
nix-repl> :p builtins.split "\/" "foo/bar"
[
  "foo"
  [ ]
  "bar"
]

nix-repl> :p builtins.split "/" "foo/bar"
[
  "foo"
  [ ]
  "bar"
]
```
