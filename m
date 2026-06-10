From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Wed, 10 Jun 2026 19:36:33 +0000
Message-ID: <517881.rc3391019121@nixpkgs.nixlore.dev>
In-Reply-To: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3391019121
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1225,9 +1225,7 @@ let
>            let
>              d = head defs;
>            in
> -          addErrorContext "while evaluating definitions from `${d.file}':" (
> -            !(isAttrs d.value && d.value ? _type)
> -          )
> +          addErrorContext "while evaluating definitions from `${d.file}':" (!d.value ? _type)

✔️  Confirmed.; wasn't so sure anymore. 
```
nix-repl> d = { value = 1; }

nix-repl> d.value ? _type
false
```
