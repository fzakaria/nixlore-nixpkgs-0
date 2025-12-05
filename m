From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix cygwin build
Date: Fri, 05 Dec 2025 20:43:12 +0000
Message-ID: <468144.rc2593942125@nixpkgs.nixlore.dev>
In-Reply-To: <468144.rc2593901294@nixpkgs.nixlore.dev>
References: <468144@nixpkgs.nixlore.dev> <468144.rc2593901294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468144#discussion_r2593942125
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -63,7 +65,9 @@ let
>          inherit hash;
>        };
>  
> -      inherit patches;
> +      patches =
> +        # https://cygwin.com/cgit/cygwin-packages/openssl/plain/openssl-3.0.18-skip-dllmain-detach.patch?id=219272d762128451822755e80a61db5557428598
> +        patches ++ lib.optional stdenv.hostPlatform.isCygwin ./openssl-3.0.18-skip-dllmain-detach.patch;

Yeah, that's probably better.  It doesn't apply to 1.1 anyway
