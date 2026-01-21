From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 09:16:19 +0000
Message-ID: <481927.rc2711653397@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2711653397
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +      --set-default DATA_DIR "/var/lib/pdfding" \
> +      --prefix PYTHONPATH : "$pythonPath"
> +
> +    makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/pdfding-start \
> +      --set-default DATA_DIR "/var/lib/pdfding" \
> +      --prefix PYTHONPATH : "$pythonPath:$pdfdingDir" \
> +      --add-flags '--bind ''${HOST_IP:-127.0.0.1}:''${HOST_PORT:-8080} core.wsgi:application'
> +  '';

According to [the documentation](https://github.com/NixOS/nixpkgs/blob/8558d832518cce18ac32a9e4c4ae9e4b25982eae/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters), `PYTHONPATH` should supposedly be already passed to `makeWrapperArgs`, but we may have to [copy the executables to the output, first](https://github.com/NixOS/nixpkgs/blob/8836687c0514974a6f40521fe8e33dae84b981cc/pkgs/development/interpreters/python/wrapper.nix#L62)? In any case, we might as well make use of this to not duplicate the flags.

```suggestion
  env.PDFDING_DIR = "${placeholder "out"}/${python.sitePackages}/pdfding";

  makeWrapperArgs = [
    "--set-default DATA_DIR /var/lib/pdfding"
    # allow for gunicorn processes to have access to Python packages
    "--prefix PYTHONPATH : "
    "${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}:${finalAttrs.env.PDFDING_DIR}"
  ];

  postInstall = ''
    mkdir -p $out/bin

    makeWrapper "$PDFDING_DIR/manage.py" $out/bin/pdfding-manage \
      $makeWrapperArgs

    makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/pdfding-start \
      --add-flags '--bind ''${HOST_IP:-127.0.0.1}:''${HOST_PORT:-8080} core.wsgi:application' \
      $makeWrapperArgs
  '';
```
