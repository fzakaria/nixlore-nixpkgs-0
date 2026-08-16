From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcat-openbsd: refactor, enable checks, 1.234-2 -> 1.238-1
Date: Sun, 16 Aug 2026 23:13:23 +0000
Message-ID: <546469.rc3793048170@nixpkgs.nixlore.dev>
In-Reply-To: <546469.patch.74ed43b24ea9@nixpkgs.nixlore.dev>
References: <546469@nixpkgs.nixlore.dev> <546469.patch.74ed43b24ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546469#discussion_r3793048170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcat-openbsd/package.nix b/pkgs/by-name/ne/netcat-openbsd/package.nix
> @@ -2,55 +2,95 @@
> [...]
> -    license = lib.licenses.bsd3;
> +    license = with lib.licenses; [
> +      bsd2
> +      bsd3
> +    ];
>      platforms = lib.platforms.unix;
>      mainProgram = "nc";
>      # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs

This should than be badPlatforms if darwin is not supported at all, as broken suggests it can be fixed
