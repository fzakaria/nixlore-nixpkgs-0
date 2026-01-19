From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Mon, 19 Jan 2026 10:41:27 +0000
Message-ID: <481461.rc2704205303@nixpkgs.nixlore.dev>
In-Reply-To: <481461@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#discussion_r2704205303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npm/package.nix b/pkgs/by-name/np/npm/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +  postInstall = ''
> +    installManPage man/man*/*
> +    installShellCompletion --bash --name npm lib/utils/completion.sh
> +    installShellCompletion --zsh --name npm lib/utils/completion.sh
> +    installShellCompletion --fish --name npm lib/utils/completion.fish

```suggestion
    installShellCompletion --name npm \
      --bash lib/utils/completion.sh
      --zsh lib/utils/completion.sh
      --fish lib/utils/completion.fish
```
