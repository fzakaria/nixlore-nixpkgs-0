From: "BIOS9" <BIOS9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slinktool: init at 4.5.0
Date: Tue, 03 Feb 2026 09:40:37 +0000
Message-ID: <476795.rc2758162477@nixpkgs.nixlore.dev>
In-Reply-To: <476795.rc2758138208@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev> <476795.rc2758138208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795#discussion_r2758162477
X-GitHub-Login: BIOS9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slinktool/package.nix b/pkgs/by-name/sl/slinktool/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # slinktool uses K&R-style function pointers in some places; fails with modern GCC
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D slinktool $out/bin/${finalAttrs.meta.mainProgram}

OK, I've updated it.

Can you help me understand why it's preferred to hard-code the path there?
