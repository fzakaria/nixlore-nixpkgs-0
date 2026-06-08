From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:08:26 +0000
Message-ID: <525997.rc3376639605@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3376616160@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3376616160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376639605
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      --offline \
> +      --frozen
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    site="$out/lib/${python.libPrefix}/site-packages"

Fixed. Replaced $out/lib/${python.libPrefix}/site-packages with $out/${python.sitePackages}, which is the standard nixpkgs idiom.
