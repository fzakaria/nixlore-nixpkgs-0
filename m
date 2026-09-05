From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-admin-sortable2: include missing files
Date: Sat, 05 Sep 2026 14:09:13 +0000
Message-ID: <546652.rc3940862737@nixpkgs.nixlore.dev>
In-Reply-To: <546652.rc3876742534@nixpkgs.nixlore.dev>
References: <546652@nixpkgs.nixlore.dev> <546652.rc3876742534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546652#discussion_r3940862737
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-admin-sortable2/default.nix b/pkgs/development/python-modules/django-admin-sortable2/default.nix
> @@ -42,10 +51,27 @@ buildPythonPackage rec {
> [...]
>    '';
>  
>    pythonImportsCheck = [ "adminsortable2" ];
>  
> +  # See https://github.com/jrief/django-admin-sortable2/blob/899402aa0aac301d27dc1c16116dc7c067bf4461/.github/workflows/publish.yml#L37-L50
> +  configurePhase =
> +    let
> +      djangoVersion = lib.join "." (lib.take 2 (builtins.splitVersion django.version));

Nice, I didn’t know about this function.
