From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Mon, 12 Oct 2026 11:09:49 +0000
Message-ID: <572090.rc4247335607@nixpkgs.nixlore.dev>
In-Reply-To: <572090.patch.a65a5a821a3f@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev> <572090.patch.a65a5a821a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#discussion_r4247335607
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplefix/default.nix b/pkgs/development/python-modules/simplefix/default.nix
> @@ -5,31 +5,30 @@
> [...]
> +    "--start-directory=test"
>    ];
>  
>    meta = {
>      description = "Simple FIX Protocol implementation for Python";
>      homepage = "https://github.com/da4089/simplefix";
> -    changelog = "https://github.com/da4089/simplefix/releases/tag/v${version}";
> +    changelog = "https://github.com/da4089/simplefix/releases/tag/${finalAttrs.src.tag}";

```suggestion
    ${if finalAttrs.src.tag or null != null then "changelog" else null} = "https://github.com/da4089/simplefix/releases/tag/${finalAttrs.src.tag}";
```
