From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 22:04:41 +0000
Message-ID: <498942.rc2997902509@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997902509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +    cp -r shelfmark $out/share/shelfmark
> +    cp -r data $out/share/data
> +    ln -s ${finalAttrs.passthru.frontend} $out/share/frontend-dist
> +
> +    cat > $out/bin/shelfmark <<'WRAPPER'
> +    #!/bin/sh
> +    exec python -m gunicorn.app.wsgiapp \

```suggestion
    exec ${python3Packages.python.interpreter} -m gunicorn.app.wsgiapp \
```
