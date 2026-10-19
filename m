From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 19:42:21 +0000
Message-ID: <569770.rc4318067020@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4311590880@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4311590880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4318067020
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -104,116 +106,89 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      wrapArgs+=(--prefix PATH : ${lib.makeBinPath [ sysctl ]})
> +    ''}
> +    ${lib.optionalString waylandSupport ''
> +      wrapArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]})
> +    ''}
> +
> +    wrapProgram $out/bin/opencode "''${wrapArgs[@]}"

Leaving the guard for a follow-up as you suggested. Happy to switch to `makeWrapper` here if you decide you want it in this PR after all.
