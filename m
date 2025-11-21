From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add frontend build support to fix missing app/dist (fixes darwin)
Date: Fri, 21 Nov 2025 09:01:14 +0000
Message-ID: <463322.rc2549018230@nixpkgs.nixlore.dev>
In-Reply-To: <463322.rc2546221664@nixpkgs.nixlore.dev>
References: <463322@nixpkgs.nixlore.dev> <463322.rc2546221664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463322#discussion_r2549018230
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -147,6 +150,13 @@ goBuild (finalAttrs: {
> [...]
>    vendorHash = "sha256-rKRRcwmon/3K2bN7iQaMap5yNYKMCZ7P0M1C2hv4IlQ=";
>  
> +  npmDeps = fetchNpmDeps {
> +    src = "${finalAttrs.src}/app/ui/app";
> +    hash = "sha256-VokHB501c8GJVqPcBEN+x3lOR161e4VCPg1ggbNJCP0=";
> +  };
> +
> +  npmRoot = "app/ui/app";

I think I'd make the FE a separate drv with the same source and optionally install its output
