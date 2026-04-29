From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-gonest: init at 0-unstable-2025-12-17
Date: Wed, 29 Apr 2026 20:40:52 +0000
Message-ID: <505796.rc3164034311@nixpkgs.nixlore.dev>
In-Reply-To: <505796.rc3138391595@nixpkgs.nixlore.dev>
References: <505796@nixpkgs.nixlore.dev> <505796.rc3138391595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505796#discussion_r3164034311
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-gonest/package.nix b/pkgs/by-name/gh/gh-gonest/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  # Use --suffix to ensure that, if the user has a `gh` executable (e.g.
> +  # because they've set `programs.gh.package` in Home Manager), then that gets
> +  # picked up first.
> +  postFixup = ''
> +    wrapProgram "$out"/bin/gh-gonest \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.buildInputs}

I've ended up defining a local variable rather than using `[ gh jq ]` inside the string interpolation; the formatter requires line breaks with a multi-element list, and I'm not a fan of multi-line expressions within string interpolation.
