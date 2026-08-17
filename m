From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsof: modernize
Date: Mon, 17 Aug 2026 18:50:17 +0000
Message-ID: <547587.rc3797964343@nixpkgs.nixlore.dev>
In-Reply-To: <547587.patch.73d85b298e42@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev> <547587.patch.73d85b298e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587#discussion_r3797964343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
> @@ -76,14 +80,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Fix references from man page https://github.com/lsof-org/lsof/issues/66
>      substituteInPlace Lsof.8 \
>        --replace ".so ./00DIALECTS" "" \
>        --replace ".so ./version" ".ds VN ${finalAttrs.version}"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall

Defining preInstall and installPhase here is kinda strange
