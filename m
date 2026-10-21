From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Wed, 21 Oct 2026 20:08:09 +0000
Message-ID: <567684.rc4341426501@nixpkgs.nixlore.dev>
In-Reply-To: <567684.patch.48d874f86878@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.patch.48d874f86878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4341426501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
> @@ -51,6 +82,97 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      finalAttrs.passthru.optional-dependencies.google
> +      ++ finalAttrs.passthru.optional-dependencies.realtime;
> +    groq = [ groq ];
> +    huggingface = lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64) [
> +      # hf-xet is x86_64/aarch64-only upstream
> +      huggingface-hub
> +      hf-xet
> +    ];

```suggestion
    huggingface = [
      huggingface-hub
    ]
    ++ lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64) [
      hf-xet
    ];
```
