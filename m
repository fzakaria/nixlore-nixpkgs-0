From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: prepare to switch default from unwrapped to wrapped
Date: Wed, 12 Nov 2025 20:22:49 +0000
Message-ID: <461029.rc2519704315@nixpkgs.nixlore.dev>
In-Reply-To: <461029.rc2519638083@nixpkgs.nixlore.dev>
References: <461029@nixpkgs.nixlore.dev> <461029.rc2519638083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461029#discussion_r2519704315
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6543,11 +6543,13 @@ with pkgs;
>  
>    mkdocs = with python3Packages; toPythonApplication mkdocs;
>  
> +  mold = lib.warn "mold package will switch from being unwrapped to being wrapped; use explicit mold-wrapped or mold-unwrapped in the interim" mold-wrapped;

Hmmm? The whole point was to force downstream to pick wrapped or unwrapped, so it's OK to switch the `mold` itself. I just missed a spot somewhere where in nixpkgs where I need to switch to `-unwrapped` or `-wrapped`.
