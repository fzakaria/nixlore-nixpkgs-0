From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Fri, 04 Sep 2026 23:40:46 +0000
Message-ID: <552984.rc3938593267@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3938593267
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    mainProgram = "aurral";
> +    homepage = "https://aurral.org";
> +    changelog = "https://github.com/lklynet/aurral/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      hougo
> +      staticdev
> +    ];

list linux as supported platform, otherwise it will try to eval darwin and fail because of jemalloc. (I don't know if it is supposed to run on darwin; I think it's ok to start with just linux and see if anyone is interested in darwin later.)
