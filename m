From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Wed, 21 Oct 2026 20:09:56 +0000
Message-ID: <567684.rc4341442918@nixpkgs.nixlore.dev>
In-Reply-To: <567684.patch.48d874f86878@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.patch.48d874f86878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4341442918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
> @@ -51,6 +82,97 @@ buildPythonPackage (finalAttrs: {
> [...]
> +      # hf-xet is x86_64/aarch64-only upstream
> +      huggingface-hub
> +      hf-xet
> +    ];
> +    logfire = [ logfire ] ++ logfire.optional-dependencies.httpx;
> +    mcp = [ fastmcp-slim ] ++ fastmcp-slim.optional-dependencies.client;
> +    mcp-tasks = [
> +      # fastmcp-tasks is not packaged yet (requires FastMCP 4)

```suggestion
      # fastmcp-tasks is not packaged yet (requires FastMCP 4)
      fastmcp-slim
    ]
    ++ fastmcp-slim.optional-dependencies.client;
```
