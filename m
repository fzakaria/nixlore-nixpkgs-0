From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: refactor for easier overriding
Date: Wed, 01 Jul 2026 16:07:59 +0000
Message-ID: <517473.rc3507435599@nixpkgs.nixlore.dev>
In-Reply-To: <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
References: <517473@nixpkgs.nixlore.dev> <517473.patch.5a9cb67b6e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517473#discussion_r3507435599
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

Can we also inherit meta from the main package?
