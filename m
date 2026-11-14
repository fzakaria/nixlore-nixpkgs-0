From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revdiff: init at 1.15.0
Date: Sat, 14 Nov 2026 07:26:34 +0000
Message-ID: <587682.rc4572224788@nixpkgs.nixlore.dev>
In-Reply-To: <587682.patch.b7c5c889a392@nixpkgs.nixlore.dev>
References: <587682@nixpkgs.nixlore.dev> <587682.patch.b7c5c889a392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587682#discussion_r4572224788
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revdiff/package.nix b/pkgs/by-name/re/revdiff/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  preCheck = ''
> +    # TestGitTopLevel expects the source directory to be a Git repository.
> +    git init --initial-branch=main
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/app $out/bin/revdiff

```suggestion
    mv $out/bin/app $out/bin/revdiff
    installShellCompletion completions/*
```
