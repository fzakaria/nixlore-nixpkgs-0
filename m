From: "jzbor" <jzbor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-sweep: init at 0.8.0
Date: Thu, 18 Dec 2025 14:19:04 +0000
Message-ID: <472014.rc2631281770@nixpkgs.nixlore.dev>
In-Reply-To: <472014.rc2631222244@nixpkgs.nixlore.dev>
References: <472014@nixpkgs.nixlore.dev> <472014.rc2631222244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472014#discussion_r2631281770
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-sweep/package.nix b/pkgs/by-name/ni/nix-sweep/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    $out/bin/nix-sweep man ./manpages
> +    installManPage ./manpages/*
> +
> +    echo "Generating shell completions"
> +    mkdir ./completions
> +    $out/bin/nix-sweep completions ./completions
> +    installShellCompletion completions/nix-sweep.{bash,fish,zsh}
> +  '';

I'd like to keep them, as it makes build stalls and build errors easier to debug. But if there's a strong sentiment I can also remove it.
