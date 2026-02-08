From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: add javascript and python runners to the package
Date: Sun, 08 Feb 2026 13:50:05 +0000
Message-ID: <487477.rc2779293187@nixpkgs.nixlore.dev>
In-Reply-To: <487477.rc2779194506@nixpkgs.nixlore.dev>
References: <487477@nixpkgs.nixlore.dev> <487477.rc2779194506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487477#discussion_r2779293187
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -87,11 +94,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    cp -r {packages,node_modules} $out/lib/n8n
>  
>      makeWrapper $out/lib/n8n/packages/cli/bin/n8n $out/bin/n8n \
>        --set N8N_RELEASE_TYPE "stable"
>  
> +    # JavaScript runner
> +    makeWrapper ${nodejs}/bin/node $out/bin/n8n-task-runner \
> +      --add-flags "$out/lib/n8n/packages/@n8n/task-runner/dist/start.js" \

Oups, an oversight. Fixed.
