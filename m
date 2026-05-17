From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Sun, 17 May 2026 00:13:29 +0000
Message-ID: <517473.rc3253771910@nixpkgs.nixlore.dev>
In-Reply-To: <517473.rc3251839449@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.rc3251839449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3253771910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
> @@ -0,0 +1,85 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/paperless-ui
> +    mv ../src/documents/static/frontend $out/lib/paperless-ui/
> +
> +    runHook postInstall
> +  '';

> Inherited it and removeAttrs-ed mainProgram from it to avoid changing the hash

If we change that has that's not a problem but it is probably wrong in this case anyhow.
