From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weblate: skip null packages in relaxDeps logic
Date: Mon, 15 Jun 2026 22:11:16 +0000
Message-ID: <532013.rc3416873633@nixpkgs.nixlore.dev>
In-Reply-To: <532013.patch.0fd69dc26c54@nixpkgs.nixlore.dev>
References: <532013@nixpkgs.nixlore.dev> <532013.patch.0fd69dc26c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532013#discussion_r3416873633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
> @@ -111,7 +111,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        ];
>      in
>      lib.concatMap (
> -      p: if lib.elem p.pname coreDeps then [ ] else [ p.pname ]
> +      p: if p == null || lib.elem p.pname coreDeps then [ ] else [ p.pname ]

```suggestion
      p: if !p ? "pname" || lib.elem p.pname coreDeps then [ ] else [ p.pname ]
```
