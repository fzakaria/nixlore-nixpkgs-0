From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean-lsp-mcp: 0.28.1 -> 0.31.0
Date: Wed, 14 Oct 2026 21:12:56 +0000
Message-ID: <568834.rc4276322957@nixpkgs.nixlore.dev>
In-Reply-To: <568834.patch.29bc96b1dbcb@nixpkgs.nixlore.dev>
References: <568834@nixpkgs.nixlore.dev> <568834.patch.29bc96b1dbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568834#discussion_r4276322957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
> @@ -4,9 +4,16 @@
> [...]
> -python3Packages.buildPythonApplication (finalAttrs: {
> +let
> +  pythonPackages = python3Packages.overrideScope (
> +    self: super: {
> +      mcp = self.mcp_2;
> +    }
> +  );
> +in

```suggestion
```
