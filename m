From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Tue, 06 Jan 2026 19:23:25 +0000
Message-ID: <477422.rc2666027913@nixpkgs.nixlore.dev>
In-Reply-To: <477422.rc2665966415@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev> <477422.rc2665966415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#discussion_r2666027913
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -18,20 +18,20 @@
> [...]
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_10;
> -    fetcherVersion = 2;
> -    hash = "sha256-JlW08N9LuwmWqZsXmu4uMAHO0cb8XtOmtER7Bt/Vg8A=";
> +    fetcherVersion = 3;
> +    hash = "sha256-sLBchFVGxxCIidxOtgN8sjXcryHx/zGdcmtuqY3EmfE=";

Changing the `fetcherVersion` changed the output of the `fetchPnpmDeps` function, therefore the hash is different.
Because previously you built a different version of it that had the `sha256-sLBchFVGxxCIidxOtgN8sjXcryHx/zGdcmtuqY3EmfE=` hash, it got saved into your nix store. Unfortunately with fixed output derivations, once Nix finds a store path based on the hash, it doesn't care about the other information.
To experiment with this yourself, you can change for example to version to a non-existent 3.0.0 which will change `src.tag` and it won't complain about the hash being wrong, it will use the old 2.4.0 source silently.
You can rebuild FODs to make sure the hash is up to date: `nix build -f . n8n.pnpmDeps --rebuild` and `nix build -f . n8n.src --rebuild`.
