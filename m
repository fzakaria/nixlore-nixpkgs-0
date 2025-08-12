From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-docs: fix mail notifications
Date: Tue, 12 Aug 2025 15:50:36 +0000
Message-ID: <432753.rc2270372723@nixpkgs.nixlore.dev>
In-Reply-To: <432753.patch.5597a4f8f9f8@nixpkgs.nixlore.dev>
References: <432753@nixpkgs.nixlore.dev> <432753.patch.5597a4f8f9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432753#discussion_r2270372723
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
> @@ -108,6 +139,9 @@ python.pkgs.buildPythonApplication rec {
>          --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
>        makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/gunicorn \
>          --prefix PYTHONPATH : "${pythonPath}:$out/${python.sitePackages}"
> +
> +      mkdir -p $out/${python.sitePackages}/core/templates
> +      cp -vr ${mail-templates}/ $out/${python.sitePackages}/core/templates/mail

Couldn't we just `ln` instead of copying the full directory?
