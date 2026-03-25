From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mftrace: patch for GCC15 to fix linux build
Date: Wed, 25 Mar 2026 23:04:36 +0000
Message-ID: <503280.rc2991570718@nixpkgs.nixlore.dev>
In-Reply-To: <503280.patch.9fd154c7a912@nixpkgs.nixlore.dev>
References: <503280@nixpkgs.nixlore.dev> <503280.patch.9fd154c7a912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503280#discussion_r2991570718
X-GitHub-Login: xworld21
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

Heh, I missed this, thanks. It turns out I was not watching the mftrace repository. There is a patch available there
https://github.com/hanwen/mftrace/pull/18
that probably fixes the issue without compiler flags. I don't have particular opinions about which approach is more appropriate.
