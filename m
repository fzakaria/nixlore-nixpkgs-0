From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Sat, 18 Apr 2026 18:44:02 +0000
Message-ID: <509346.rc3105647693@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3101832402@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3101832402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3105647693
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,407 @@
> [...]
> +        log-4xx = true
> +        log-5xx = true
> +        endif =
> +      '';
> +
> +      # Shell snippet that loads credentials from files at service start so
> +      # that secrets never appear in the Nix store.
> +      loadSecrets = optionalString (usePostgres && cfg.database.passwordFile != null) ''

oh, this is actually a bug from something I wasn't exercising in my own usage of the module. In reality, all services should be loading this, including the linkding-manage script. I agree, I'm going to just get rid of the database.passwordFile option so that this whole thing becomes simpler and expect users to supply the password as the LD_DB_PASSWORD environment variable in the environmentFile configuration option.
