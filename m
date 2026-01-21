From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 08:48:42 +0000
Message-ID: <481927.rc2711546110@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2711546110
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +
> +    makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/pdfding-start \
> +      --set-default DATA_DIR "/var/lib/pdfding" \
> +      --prefix PYTHONPATH : "$pythonPath:$pdfdingDir" \
> +      --add-flags '--bind ''${HOST_IP:-127.0.0.1}:''${HOST_PORT:-8080} core.wsgi:application'
> +  '';
> +
> +  pythonRelaxDeps = true;

No need to relax everything. This way, we'll know when and what could potentially break the package.

```suggestion
  pythonRelaxDeps = [
    "django"
    "django-allauth"
    "huey"
    "minio"
    "pypdf"
    "pypdfium2"
  ];
```
