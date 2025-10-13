From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: disable python on different cpu bits
Date: Mon, 13 Oct 2025 09:01:59 +0000
Message-ID: <451600.rc2425632602@nixpkgs.nixlore.dev>
In-Reply-To: <451600.patch.dc53b6976a6b@nixpkgs.nixlore.dev>
References: <451600@nixpkgs.nixlore.dev> <451600.patch.dc53b6976a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451600#discussion_r2425632602
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -16,7 +16,11 @@
> [...]
>    coreutils,
>  
> -  enablePython ? !stdenv.hostPlatform.isStatic,
> +  enablePython ?
> +    !(
> +      stdenv.hostPlatform.isStatic
> +      || stdenv.hostPlatform.parsed.cpu.bits != stdenv.buildPlatform.parsed.cpu.bits
> +    ),

Nit: this is currently `!(broken || broken)`, we could make it `!broken && !broken`:
```suggestion
      !stdenv.hostPlatform.isStatic
      && stdenv.hostPlatform.parsed.cpu.bits == stdenv.buildPlatform.parsed.cpu.bits,
```

This is what we currently do in `libapparmor`, which has a similar problem:
https://github.com/NixOS/nixpkgs/blob/0b4defa2584313f3b781240b29d61f6f9f7e0df3/pkgs/by-name/li/libapparmor/package.nix#L14-L19
