From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: preserve string context in toOption
Date: Wed, 28 Oct 2026 07:13:56 +0000
Message-ID: <542140.rc4397854894@nixpkgs.nixlore.dev>
In-Reply-To: <542140.rc4397741569@nixpkgs.nixlore.dev>
References: <542140@nixpkgs.nixlore.dev> <542140.rc4397741569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542140#discussion_r4397854894
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -347,6 +347,9 @@ rec {
>        "true"
>      else if x == false then
>        "false"
> +    else if builtins.isPath x then
> +      # preserve string context; toString on a path drops it

https://nix.dev/manual/nix/2.35/language/string-context.html

for some reason `toString` on path https://nix.dev/manual/nix/2.35/language/builtins.html#builtins-toString clears context, which means if you build locally and `nix copy`, it will not copy path passed in one of options

I assumed this is a known gotcha since clodebase is full of 
```
              (map (x: if isPath x then "${x}" else x))
```

we should at least document `toString` maybe, but this solved edge case we encountered in systemd
