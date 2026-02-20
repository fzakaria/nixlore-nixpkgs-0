From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fence: init at 0.1.32
Date: Fri, 20 Feb 2026 11:59:40 +0000
Message-ID: <481033.rc2832871355@nixpkgs.nixlore.dev>
In-Reply-To: <481033.rc2830733693@nixpkgs.nixlore.dev>
References: <481033@nixpkgs.nixlore.dev> <481033.rc2830733693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481033#discussion_r2832871355
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    bubblewrap
> +    socat
> +    bpftrace
> +  ];

That is a really nice pattern, I'll do that. In the meantime, this is where I go the impression that buildInputs are available at runtime to applications: https://nixos.org/manual/nixpkgs/stable/#var-stdenv-buildInputs

It seems to me that both approaches probably work? Is that wrong, or are there any tradeoffs that I'm not aware of yet? (Sorry, haven't really found anything in the docs about that yet)
