From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.shiny: 1.4.0 -> 1.5.0
Date: Sun, 16 Nov 2025 16:18:24 +0000
Message-ID: <462093.rc2532059439@nixpkgs.nixlore.dev>
In-Reply-To: <462093.patch.daf595514d8d@nixpkgs.nixlore.dev>
References: <462093@nixpkgs.nixlore.dev> <462093.patch.daf595514d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462093#discussion_r2532059439
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shinychat/default.nix b/pkgs/development/python-modules/shinychat/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +      ollama
> +      openai
> +      pydantic
> +      tokenizers
> +    ];
> +  };
> +
> +  passthru.tests.pytest = shinychat.overridePythonAttrs {

```suggestion
  passthru.tests.pytest = shinychat.overridePythonAttrs {
    doCheck = true;
  };
```
and include `nativeCheckInputs` in the normal derivation.
