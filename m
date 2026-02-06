From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: add javascript and python runners to the package
Date: Fri, 06 Feb 2026 23:56:03 +0000
Message-ID: <487477.rc2776473344@nixpkgs.nixlore.dev>
In-Reply-To: <487477.patch.92ce05ae63fa@nixpkgs.nixlore.dev>
References: <487477@nixpkgs.nixlore.dev> <487477.patch.92ce05ae63fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487477#discussion_r2776473344
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -87,11 +94,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      makeWrapper $out/lib/n8n/packages/cli/bin/n8n $out/bin/n8n \
>        --set N8N_RELEASE_TYPE "stable"
>  
> +    # JavaScript runner
> +    makeWrapper ${nodejs}/bin/node $out/bin/n8n-task-runner \
> +      --add-flags "$out/lib/n8n/packages/@n8n/task-runner/dist/start.js" \
> +      --prefix NODE_PATH : "$out/lib/n8n/node_modules"

This seems to be redundant as it uses relative lookups.

```suggestion
      --add-flags "$out/lib/n8n/packages/@n8n/task-runner/dist/start.js"
```
