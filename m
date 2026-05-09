From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv.mkDerivation: more performance cleanups
Date: Sat, 09 May 2026 23:59:38 +0000
Message-ID: <514797.rc3214065689@nixpkgs.nixlore.dev>
In-Reply-To: <514797.patch.1aea84e9f7dd@nixpkgs.nixlore.dev>
References: <514797@nixpkgs.nixlore.dev> <514797.patch.1aea84e9f7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514797#discussion_r3214065689
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -630,6 +616,22 @@ let
> [...]
> +                      # disabling strictflexarrays1 implies strictflexarrays3 should also be disabled
> +                      (concretizeFlagImplications "strictflexarrays1" [ "strictflexarrays3" ])
> +                      # disabling libcxxhardeningfast implies libcxxhardeningextensive should also be disabled
> +                      (concretizeFlagImplications "libcxxhardeningfast" [ "libcxxhardeningextensive" ])
> +                    ]
> +                  )) (defaultHardeningFlags ++ hardeningEnable);
> +            in
>              concatStringsSep " " enabledHardeningOptions;

Presumably we could just inline this variable to avoid an env? But `unique` is slow anyway, so, eh. On the other hand I think the `unique` is pointless here because it immediately gets turned into an associative array in Bash. And it *also* recomputes which hardening flags were disabled. So… we could just skip all of this Nix logic and splat a `NIX_HARDENING_{ENABLE,DISABLE}` directly and let Bash handle it?
