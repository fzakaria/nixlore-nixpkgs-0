From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 17 Aug 2026 17:15:29 +0000
Message-ID: <552262.rc3797465993@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3797258864@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3797258864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3797465993
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +      runHook postBuild
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out
> +      find . -type d -name node_modules -exec cp -R --parents {} $out \;

Well yes that's for single package Node packages, but omp is a monorepo with multiple workspace packages (coding-agent, collab-web, natives, etc)

When bun install runs across workspaces it can populate ./node_modules as well as nested ./packages/*/node_modules so that block preserves the entire monorepo workspace directory tree.
I don't remember which package I copied that behavior from but I think it was opencode

There might be better ways to do this, but at least it's there
