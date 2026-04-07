From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: 1.49 -> 1.51
Date: Tue, 07 Apr 2026 21:17:57 +0000
Message-ID: <507585.rc3047917989@nixpkgs.nixlore.dev>
In-Reply-To: <507585.patch.d6244a712933@nixpkgs.nixlore.dev>
References: <507585@nixpkgs.nixlore.dev> <507585.patch.d6244a712933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507585#discussion_r3047917989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-cache/default.nix b/pkgs/development/python-modules/requests-cache/default.nix
> @@ -57,12 +56,15 @@ buildPythonPackage rec {
> [...]
> -    json = [ ujson ];
>      security = [ itsdangerous ];
>      yaml = [ pyyaml ];
> +    all = [
> +      orjson
> +      ujson
> +    ]
> +    ++ (with finalAttrs.optional-dependencies; dynamodb ++ mongodb ++ redis ++ security ++ yaml);

```suggestion
    ++ lib.concatAttrValues (lib.removeAttrs finalAttrs.optional-dependencies [ "all" ]);
```
