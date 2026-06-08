From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:02:41 +0000
Message-ID: <525997.rc3376616208@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376616208
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      --offline \
> +      --frozen
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    site="$out/lib/${python.libPrefix}/site-packages"

Same issue as in `prototext-codec`: the site-packages path is assembled manually. Using `${python.sitePackages}` is the standard approach in nixpkgs and is less error-prone across Python variants.
