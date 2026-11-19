From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlude: 0.7.28.2 -> 0.7.28.9
Date: Thu, 19 Nov 2026 18:34:52 +0000
Message-ID: <584776.rc4633320217@nixpkgs.nixlore.dev>
In-Reply-To: <584776.rc4633082416@nixpkgs.nixlore.dev>
References: <584776@nixpkgs.nixlore.dev> <584776.rc4633082416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584776#discussion_r4633320217
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interlude/package.nix b/pkgs/by-name/in/interlude/package.nix
> @@ -26,46 +29,48 @@ buildDotnetModule {
> [...]
> -    })
> +    ./fix-paths.patch
>    ];
> 
> +  postPatch = ''
> +    # support .NET 10.0
> +    find . -name '*.fsproj' -exec sed -i \
> +      's|<TargetFramework>net9[.]0</TargetFramework>|<TargetFramework>net10.0</TargetFramework>|g' {} +

Causes errors like this:

```
error NETSDK1005: Assets file '/build/source/engine/src/obj/project.assets.json' doesn't have a target for 'net9.0'. Ensure that restore has run and that you have included 'net9.0' in the TargetFrameworks for your project. [/build/source/engine/src/Percyqaz.Flux.fsproj]
```

Seems that `-p` does not propagate to projects in subdirectories.
