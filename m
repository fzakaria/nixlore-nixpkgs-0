From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Wed, 23 Sep 2026 03:06:35 +0000
Message-ID: <552262.rc4078689796@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3980218207@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3980218207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r4078689796
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    find $out/lib/omp/node_modules -type f -name '*.exe' -delete
> +
> +    makeWrapper "${lib.getExe bun}" "$out/bin/omp" \
> +      --add-flags "$out/lib/omp/packages/coding-agent/dist/cli.js" \
> +      ${lib.optionalString withPuppeteer ''
> +        --set PUPPETEER_SKIP_CHROMIUM_DOWNLOAD true \
> +        --set PUPPETEER_EXECUTABLE_PATH "${lib.getExe chromium}"
> +      ''}

I finally ran into needing this feature. Having it easy to enable would be nice, but chromium is quite a large enclosure so it shouldn't be on by default. Unfortunately, enabling it this way will force a user to build omp from source, which takes 15min+ for me.
