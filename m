From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Wed, 05 Aug 2026 08:41:04 +0000
Message-ID: <471079.rc3719167618@nixpkgs.nixlore.dev>
In-Reply-To: <471079.patch.9ce48289ad16@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.patch.9ce48289ad16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3719167618
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ark/wrapper.nix b/pkgs/by-name/ar/ark/wrapper.nix
> @@ -0,0 +1,71 @@
> [...]
> +      --prefix "R_HOME" ":" "${R}/lib/R" \
> +      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE"
> +
> +    JUPYTER_PATH=$out/share $out/bin/ark --install > /dev/null
> +
> +    cat $out/share/kernels/ark/kernel.json \
> +      | jq --arg R_HOME "${R}/lib/R" '.env["R_HOME"] = $R_HOME' \
> +      | jq --arg R_LIBS_SITE "$R_LIBS_SITE" '.env["R_LIBS_SITE"] = $R_LIBS_SITE' > kernel.tmp

nit: why `kernel.tmp`? why not pipe this directly to its final destination?
