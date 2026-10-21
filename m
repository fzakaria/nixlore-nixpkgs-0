From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: 1.2.0 -> 2.1.1
Date: Wed, 21 Oct 2026 20:44:19 +0000
Message-ID: <576900.rc4341765101@nixpkgs.nixlore.dev>
In-Reply-To: <576900.patch.5cad4edf4ea3@nixpkgs.nixlore.dev>
References: <576900@nixpkgs.nixlore.dev> <576900.patch.5cad4edf4ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576900#discussion_r4341765101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-grafana/package.nix b/pkgs/by-name/mc/mcp-grafana/package.nix
> @@ -2,32 +2,41 @@
> [...]
> +    "-X github.com/grafana/mcp-grafana/v2.version=${finalAttrs.version}"
>    ];
>  
> -  postInstall = ''
> -    rm $out/bin/jsonschema
> -  '';
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

```suggestion
```
That's the default.
