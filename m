From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: add javascript and python runners to the package
Date: Fri, 06 Feb 2026 23:57:26 +0000
Message-ID: <487477.rc2776476726@nixpkgs.nixlore.dev>
In-Reply-To: <487477.patch.92ce05ae63fa@nixpkgs.nixlore.dev>
References: <487477@nixpkgs.nixlore.dev> <487477.patch.92ce05ae63fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487477#discussion_r2776476726
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -87,11 +94,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    makeWrapper ${nodejs}/bin/node $out/bin/n8n-task-runner \
> +      --add-flags "$out/lib/n8n/packages/@n8n/task-runner/dist/start.js" \
> +      --prefix NODE_PATH : "$out/lib/n8n/node_modules"
> +
> +    # Python runner
> +    mkdir -p $out/lib/n8n-task-runner-python
> +    cp -r packages/@n8n/task-runner-python/* $out/lib/n8n-task-runner-python/
> +

```suggestion
```
