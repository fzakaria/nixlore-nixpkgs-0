From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: 0.24.1 -> 0.25.0; add nix-update-script, modernize
Date: Sat, 06 Jun 2026 16:58:18 +0000
Message-ID: <525109.rc3367887733@nixpkgs.nixlore.dev>
In-Reply-To: <525109.patch.eeb56f01e102@nixpkgs.nixlore.dev>
References: <525109@nixpkgs.nixlore.dev> <525109.patch.eeb56f01e102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525109#discussion_r3367887733
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -45,11 +46,13 @@ buildPythonPackage rec {
> [...]
> +
>    meta = {
>      description = "Prometheus instrumentation library for Python applications";
>      homepage = "https://github.com/prometheus/client_python";
> -    changelog = "https://github.com/prometheus/client_python/releases/tag/${src.tag}";
> +    changelog = "https://github.com/prometheus/client_python/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
>      maintainers = [ ];

```suggestion
    maintainers = with lib.maintainers; [ afh ];
```

?
