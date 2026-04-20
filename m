From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: init at 1.0.0b1.1
Date: Mon, 20 Apr 2026 14:02:51 +0000
Message-ID: <511467.rc3111222246@nixpkgs.nixlore.dev>
In-Reply-To: <511467.patch.734bac03ff7f@nixpkgs.nixlore.dev>
References: <511467@nixpkgs.nixlore.dev> <511467.patch.734bac03ff7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511467#discussion_r3111222246
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  postInstall = ''
> +    makeWrapper ${python313Packages.python.interpreter} $out/bin/lufus \
> +      --add-flags "-m lufus" \
> +      --prefix PYTHONPATH : "$out/${python313Packages.python.sitePackages}:${python313Packages.makePythonPath propagatedBuildInputs}"

Consider using `makeWrapperArgs` instead of calling `makeWrapper`. See https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters.
