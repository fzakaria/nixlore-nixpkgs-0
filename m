From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llr: init at 4.0.7b3
Date: Mon, 02 Mar 2026 23:55:22 +0000
Message-ID: <491148.rc2875322855@nixpkgs.nixlore.dev>
In-Reply-To: <491148.rc2866702352@nixpkgs.nixlore.dev>
References: <491148@nixpkgs.nixlore.dev> <491148.rc2866702352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491148#discussion_r2875322855
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llr/package.nix b/pkgs/by-name/ll/llr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInputs = [
> +    gmp
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace lprime.h \
> +      --replace-fail "#define _chdir		chdir" "#define _chdir(x) (0)"
> +  '';

But making chdir a nop doesn't sound right either.....
