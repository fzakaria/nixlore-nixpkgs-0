From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.6 -> 0.0.11
Date: Wed, 17 Sep 2025 14:05:42 +0000
Message-ID: <442446.rc2355651659@nixpkgs.nixlore.dev>
In-Reply-To: <442446.patch.3289fc5ed888@nixpkgs.nixlore.dev>
References: <442446@nixpkgs.nixlore.dev> <442446.patch.3289fc5ed888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442446#discussion_r2355651659
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -2,25 +2,76 @@
> [...]
> +    ${jq}/bin/jq 'del(.dependencies."node-pty")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
> +    ${jq}/bin/jq 'del(.dependencies."@lydell/node-pty-darwin-arm64")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
> +    ${jq}/bin/jq 'del(.dependencies."@lydell/node-pty-darwin-x64")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
> +    ${jq}/bin/jq 'del(.dependencies."@lydell/node-pty-linux-x64")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
> +    ${jq}/bin/jq 'del(.dependencies."@lydell/node-pty-win32-arm64")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
> +    ${jq}/bin/jq 'del(.dependencies."@lydell/node-pty-win32-x64")' packages/core/package.json > packages/core/package.json.tmp && mv packages/core/package.json.tmp packages/core/package.json
> +
> +    # remove node-pty dependencies from package-lock.json

I don't think the deletion here does anything and can be undone
