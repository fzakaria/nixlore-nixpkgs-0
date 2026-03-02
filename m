From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Mon, 02 Mar 2026 01:51:38 +0000
Message-ID: <495515.rc2870175422@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.e99be1b21f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2870175422
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
> @@ -1,17 +1,24 @@
> [...]
>    nixosTests,
> -}:
> +  stdenvNoCC,
>  
> +  withStaticCronet ? true,
> +  withNaiveOutbound ? true,
> +}:
> +assert withNaiveOutbound -> !withStaticCronet -> stdenvNoCC.hostPlatform.isLinux;

```suggestion
assert lib.assertMsg (withNaiveOutbound -> !withStaticCronet -> stdenvNoCC.hostPlatform.isLinux) "";
```

Please add a comment explaining the reason.
