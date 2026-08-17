From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 17 Aug 2026 16:48:10 +0000
Message-ID: <552262.rc3797311811@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3797266470@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3797266470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3797311811
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +  ++ lib.optionals withWaylandScreencast [ pipewire ];
> +
> +  dontStrip = true;
> +
> +  env = {
> +    RUSTC_BOOTSTRAP = "1";
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isx86_64 { RUSTFLAGS = "-C target-cpu=x86-64-v2"; }

It brought some optimization for my own hardware, but I didn't intended to ship this and only wanted to keep that local and fucked up the rebase apparently, I'll remove
