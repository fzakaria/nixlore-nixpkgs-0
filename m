From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskchampion-sync-server: 0.6.1 -> 0.7.0
Date: Wed, 20 Aug 2025 23:34:31 +0000
Message-ID: <429912.rc2289524941@nixpkgs.nixlore.dev>
In-Reply-To: <429912.rc2286326440@nixpkgs.nixlore.dev>
References: <429912@nixpkgs.nixlore.dev> <429912.rc2286326440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429912#discussion_r2289524941
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskchampion-sync-server/package.nix b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
> @@ -1,19 +1,32 @@
> [...]
>  
> -  cargoHash = "sha256-bsB/dPqPmzviHsGA8gtSew2PQdySNzifZ6dhu7XQ8IU=";
> +  cargoHash = "sha256-A0alSDqsqlAL0XW0rJ35rYcoyx2ndX/Xft9Qff/rr9I=";
> +
> +  preBuild = ''
> +    export OPENSSL_DIR=${lib.getDev openssl}
> +    export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
> +  '';

I did this, but put it within an `env` block. LMK if putting it as bare attrs is better I'm not 100% clear on what the right thing to do here is. Thanks!
