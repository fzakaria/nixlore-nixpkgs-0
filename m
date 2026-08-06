From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 06 Aug 2026 14:22:02 +0000
Message-ID: <471079.rc3729598148@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc3719167618@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc3719167618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3729598148
X-GitHub-Login: Th1nkK1D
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

Make sense. I'll clean this up.
