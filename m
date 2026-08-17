From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usagi: init at 1.3.0
Date: Mon, 17 Aug 2026 09:16:18 +0000
Message-ID: <553332.rc3795141444@nixpkgs.nixlore.dev>
In-Reply-To: <553332.r4950107320@nixpkgs.nixlore.dev>
References: <553332@nixpkgs.nixlore.dev> <553332.r4950107320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553332#discussion_r3795141444
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usagi/package.nix b/pkgs/by-name/us/usagi/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "--skip=templates::tests::download_with_verify_errors_when_sidecar_missing"
> +    "--skip=templates::tests::download_with_verify_passes_when_sidecar_matches"
> +    "--skip=templates::tests::download_writes_response_body_to_dest"
> +    "--skip=templates::tests::ensure_cached_fetches_extracts_on_cold_cache"
> +    "--skip=templates::tests::ensure_cached_forces_redownload_when_no_cache"
> +    "--skip=templates::tests::ensure_cached_surfaces_404_with_helpful_hint"
> +  ];
> +

```suggestion

doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];
```
This just compares the package version and the result of `usagi --version` it's always nice to have
Just don't forget to add versionCheckHook as an input
