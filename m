From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Wed, 08 Oct 2025 09:14:58 +0000
Message-ID: <427863.rc2413172376@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2413172376
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  meta = {
> +    description = "R7RS-small scheme implementation based on s7 scheme";
> +    homepage = "https://gitee.com/XmacsLabs/goldfish";
> +    license = lib.licenses.asl20;
> +    mainProgram = "goldfish";
> +    # Do not use `with lib.platforms`,
> +    # since the outer environment already has a `windows` variable
> +    platforms = with lib; platforms.unix ++ platform.windows;

I'd say that we just use lib.platforms here.  `with lib;` won't save much typing.
