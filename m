From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Wed, 01 Oct 2025 12:03:33 +0000
Message-ID: <447265.rc2394337425@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2394325748@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2394325748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2394337425
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ++ lib.optionals (!stdenvNoCC.isDarwin) [ autoPatchelfHook ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    installBin $src
> +    wrapProgram $out/bin/claude \
> +      --set DISABLE_AUTOUPDATER 1

I don't have a strong opinion here but at least for claude-code one can easily disable telemetry via the config file, so I wouldn't add these here.
