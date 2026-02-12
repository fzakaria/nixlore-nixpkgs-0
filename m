From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genefer: init at 25.12.0
Date: Thu, 12 Feb 2026 00:23:01 +0000
Message-ID: <474889.rc2796181826@nixpkgs.nixlore.dev>
In-Reply-To: <474889.patch.315bbaff50ef@nixpkgs.nixlore.dev>
References: <474889@nixpkgs.nixlore.dev> <474889.patch.315bbaff50ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474889#discussion_r2796181826
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genefer/package.nix b/pkgs/by-name/ge/genefer/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  postPatch = ''
> +
> +    # remove the static flags
> +
> +    sed -i 's/-static-libgcc//g' genefer/Makefile_linux64
> +    sed -i 's/-static-libstdc++//g' genefer/Makefile_linux64
> +    sed -i 's/-static//g' genefer/Makefile_linux64
> +

So this only works for x86_64-linux? We shall also handle aarch64-linux.
