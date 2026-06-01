From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysprof: fix dependency cycle
Date: Mon, 01 Jun 2026 05:51:32 +0000
Message-ID: <526575.rc3331922424@nixpkgs.nixlore.dev>
In-Reply-To: <526575.patch.e2cc4a8e0a64@nixpkgs.nixlore.dev>
References: <526575@nixpkgs.nixlore.dev> <526575.patch.e2cc4a8e0a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526575#discussion_r3331922424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
> @@ -70,6 +70,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # with a dependency cycle
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    gappsWrapperArgsHook
> +
> +    for program in $out/bin/*; do
> +      wrapProgram $program ''${gappsWrapperArgs[@]}

The arguments should be quoted or bash might re-split them, especially the second one.

```suggestion
      wrapProgram "$program" "''${gappsWrapperArgs[@]}"
```

See https://www.shellcheck.net/wiki/SC2068 and https://www.shellcheck.net/
