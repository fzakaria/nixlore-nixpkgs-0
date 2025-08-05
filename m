From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Tue, 05 Aug 2025 09:25:55 +0000
Message-ID: <428706.rc2253696999@nixpkgs.nixlore.dev>
In-Reply-To: <428706.rc2251947935@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev> <428706.rc2251947935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#discussion_r2253696999
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -222,5 +222,10 @@ in
> [...]
>    );
>  
> -  inherit mbuffer sanity;
> +  sanity = pkgs.buildEnv {
> +    name = "sanity";
> +    paths = sanity;
> +    ignoreCollisions = true;
> +  };

Ah, understood. I think it would be better to turn `sanity` into an attrset in this case. This way, these tests can be better reported separately. WDYT?
