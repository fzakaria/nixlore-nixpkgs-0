From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: init at 1.0.0b1.1
Date: Sat, 02 May 2026 23:02:54 +0000
Message-ID: <511467.rc3177342513@nixpkgs.nixlore.dev>
In-Reply-To: <511467.patch.734bac03ff7f@nixpkgs.nixlore.dev>
References: <511467@nixpkgs.nixlore.dev> <511467.patch.734bac03ff7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511467#discussion_r3177342513
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  postInstall = ''
> +    makeWrapper ${python313Packages.python.interpreter} $out/bin/lufus \
> +      --add-flags "-m lufus" \
> +      --prefix PYTHONPATH : "$out/${python313Packages.python.sitePackages}:${python313Packages.makePythonPath finalAttrs.propagatedBuildInputs}"
> +
> +    mkdir -p $out/share/pixmaps
> +    cp src/lufus/gui/assets/lufus.png $out/share/pixmaps/lufus.png

(a bit nitpicky) I usually see `install` used instead of `cp`, might be better to use here (grep for it in nixpkgs to find other uses
