From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: compile rpy files in the build phase
Date: Sat, 21 Feb 2026 13:59:56 +0000
Message-ID: <490290.rc2836209967@nixpkgs.nixlore.dev>
In-Reply-To: <490290.patch.d3fb03603571@nixpkgs.nixlore.dev>
References: <490290@nixpkgs.nixlore.dev> <490290.patch.d3fb03603571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490290#discussion_r2836209967
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -34,16 +34,34 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -  dontBuild = true;
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    substituteInPlace game/config.rpy --replace-fail 0.0.0-localbuild ${finalAttrs.version}
> +
> +    runHook postConfigure
> +  '';

if separate, that definitely belongs in the patchPhase
```suggestion
  postPatch = ''
    substituteInPlace game/config.rpy --replace-fail 0.0.0-localbuild ${finalAttrs.version}
  '';
```
