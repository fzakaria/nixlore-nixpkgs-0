From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcue-lang: init at 0-unstable-2025-11-12
Date: Wed, 19 Nov 2025 18:20:57 +0000
Message-ID: <461490.rc2543104775@nixpkgs.nixlore.dev>
In-Reply-To: <461490.patch.310b22e61527@nixpkgs.nixlore.dev>
References: <461490@nixpkgs.nixlore.dev> <461490.patch.310b22e61527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461490#discussion_r2543104775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcue-lang/package.nix b/pkgs/by-name/li/libcue-lang/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  vendorHash = "sha256-iZhICV5FpkJyHl42gP0rPrxobHKFId54sVVES7JZR9E=";
> +
> +  env.CGO_ENABLED = "1";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    go build -buildmode=c-shared -o libcue.so -v .

Hardcoding .so means darwin is not supported. Either we use the variable for hte shared extension here or adjust meta.platforms.
