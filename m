From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Truffleruby metadata fix
Date: Fri, 28 Aug 2026 05:21:08 +0000
Message-ID: <550585.rc3878109547@nixpkgs.nixlore.dev>
In-Reply-To: <550585.rc3876819306@nixpkgs.nixlore.dev>
References: <550585@nixpkgs.nixlore.dev> <550585.rc3876819306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550585#discussion_r3878109547
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix b/pkgs/development/compilers/graalvm/community-edition/truffleruby/default.nix
> @@ -38,4 +38,19 @@ graalvmPackages.buildGraalvmProduct {
> [...]
> +
> +    # TruffleRuby is available under any one of these licenses, see LICENCE.md
> +    # in the upstream repository.
> +    license = with lib.licenses; [
> +      epl20
> +      gpl2Only
> +      lgpl21Only
> +    ];

Thanks for alerting me to `licenses.OR`. Your suggestion didn't cleanly work (the `with` and qualified `OR` were at odds). I looked at how other multi-licensed packages work and adopted that format.
