From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Wed, 25 Nov 2026 01:05:43 +0000
Message-ID: <587727.rc4688787427@nixpkgs.nixlore.dev>
In-Reply-To: <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev> <587727.patch.251990c6c066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#discussion_r4688787427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-desktop/package.nix b/pkgs/by-name/mo/morphe-desktop/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  dependenciesJars = map fetchurl (lib.attrValues dependencies.${stdenvNoCC.hostPlatform.system});
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "morphe-desktop";
> +  version = "2.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/MorpheApp/${finalAttrs.pname}/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}-all.jar";

```suggestion
    url = "https://github.com/MorpheApp/morphe-desktop/releases/download/v${finalAttrs.version}/morphe-desktop-${finalAttrs.version}-all.jar";
```
that is an anti pattern
