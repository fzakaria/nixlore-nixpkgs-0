From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Thu, 30 Apr 2026 23:25:25 +0000
Message-ID: <515233.rc3171354990@nixpkgs.nixlore.dev>
In-Reply-To: <515233.patch.5e6376f69bec@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev> <515233.patch.5e6376f69bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233#discussion_r3171354990
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -256,6 +256,25 @@ let
> [...]
>            && !isStatic;
>  
> +        # FIXME: placeholder name and probably should compose to create hasSharedLibraries
> +        # instead of duplicating.
> +        # Whether the platform supports relocatable / position-independent code natively
> +        # even if shared libraries are disabled (so true in pkgsStatic on x86_64-linux)
> +        # Bare metal targets — arm-none-eabi, various embedded … — lack such support
> +        canReloc =

Need input on naming and the conceptual split here.
