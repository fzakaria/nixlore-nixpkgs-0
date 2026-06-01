From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysprof: fix dependency cycle
Date: Mon, 01 Jun 2026 05:46:57 +0000
Message-ID: <526575.rc3331907450@nixpkgs.nixlore.dev>
In-Reply-To: <526575.patch.e2cc4a8e0a64@nixpkgs.nixlore.dev>
References: <526575@nixpkgs.nixlore.dev> <526575.patch.e2cc4a8e0a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526575#discussion_r3331907450
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
> @@ -70,6 +70,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
> 
> +  # need to manually wrap the binaries in $out, otherwise $out<->$lib end up
> +  # with a dependency cycle
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    gappsWrapperArgsHook

This should automatically run in `preFixup` IIRC, so if you change this to `postFixup`, it should not be needed.
