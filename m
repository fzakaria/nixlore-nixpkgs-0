From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcscliteWithPolkit: mark as broken on darwin
Date: Mon, 21 Jul 2025 16:58:12 +0000
Message-ID: <427194.rc2219755587@nixpkgs.nixlore.dev>
In-Reply-To: <427194.patch.4b4abe2fa59c@nixpkgs.nixlore.dev>
References: <427194@nixpkgs.nixlore.dev> <427194.patch.4b4abe2fa59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427194#discussion_r2219755587
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
> @@ -132,5 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = [ lib.maintainers.anthonyroussel ];
>      pkgConfigModules = [ "libpcsclite" ];
>      platforms = lib.platforms.unix;
> +    broken = (polkitSupport -> !dbusSupport) || (systemdSupport -> !dbusSupport);

Should it be:


```suggestion
    broken = !(polkitSupport -> dbusSupport) || !(systemdSupport -> dbusSupport);
```

?

(Or equivalent — feels like this logic can be simplified)

Also: the flake checks are failing due to this change
