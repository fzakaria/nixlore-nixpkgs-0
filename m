From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sun, 11 Jan 2026 10:19:29 +0000
Message-ID: <478575.rc2679411953@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678728225@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678728225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2679411953
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/darwin.nix b/pkgs/applications/editors/jetbrains/builder/darwin.nix
> @@ -1,57 +1,57 @@
> [...]
> -  productShort,
> -  src,
> -  version,
> -  passthru,
> -
> -  plugins ? [ ],
> +  excludeDrvArgNames,
>    ...

Can't:
https://github.com/NixOS/nixpkgs/actions/runs/20893525458/job/60028336849?pr=478575
```
       >        error: function 'anonymous lambda' called with unexpected argument 'forceWayland'
       >        at /nix/store/32xhkb67nvldz2g288689yx999hxyrmc-source/pkgs/applications/editors/jetbrains/builder/darwin.nix:3:1:
       >             2|
       >             3| {
       >              | ^
       >             4|   lib,
```

When I'll move these out of the callPackage args in a follow-up PR I'll remove the `...` here.
