From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 03:01:52 +0000
Message-ID: <451514.rc2434428268@nixpkgs.nixlore.dev>
In-Reply-To: <451514.r3342901563@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.r3342901563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2434428268
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13483,6 +13502,11 @@ with pkgs;
>    npush = callPackage ../games/npush { };
>    run-npush = callPackage ../games/npush/run.nix { };
>  
> +  onscripter = callPackage ../by-name/on/onscripter/package.nix {
> +    # Check unpatched Makefile.Linux for the Lua version
> +    lua = lua5_1;
> +  };

I think per https://github.com/NixOS/nixpkgs/pull/444420 we would prefer this to be an explicit `lua5_1` argument in `onscripter` now rather than adding an entry to `all-packages.nix`.
