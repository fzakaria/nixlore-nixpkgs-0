From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:20:49 +0000
Message-ID: <442904.rc2352866353@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352866353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +      runHook preBuild
> +
> +      # Increase Angular budget limit to avoid build warnings
> +      if [ -f "angular.json" ]; then
> +        # Update the budget in angular.json to allow larger bundle size
> +        sed -i 's/"maximumError": "4mb"/"maximumError": "6mb"/g' angular.json
> +        sed -i 's/"maximumWarning": "2mb"/"maximumWarning": "5mb"/g' angular.json
> +      fi

Do we really care about the warning?
