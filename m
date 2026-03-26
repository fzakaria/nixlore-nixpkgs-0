From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mftrace: patch for GCC15 to fix linux build
Date: Thu, 26 Mar 2026 08:38:39 +0000
Message-ID: <503280.rc2993278922@nixpkgs.nixlore.dev>
In-Reply-To: <503280.rc2991570718@nixpkgs.nixlore.dev>
References: <503280@nixpkgs.nixlore.dev> <503280.rc2991570718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503280#discussion_r2993278922
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mftrace/package.nix b/pkgs/by-name/mf/mftrace/package.nix
> @@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "02ik25aczkbi10jrjlnxby3fmixxrwm2k5r4fkfif3bjfym7nqbc";
>    };
>  
> +  # Since C23, `true`, `false`, and `bool` are keywords, so the build fails
> +  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
> +

Ah, good find. Given that #475479 mentions finding a patch as the first resolution option, let's go with that. I found the original patch from the debian packagers, so I'll pull it from there.
