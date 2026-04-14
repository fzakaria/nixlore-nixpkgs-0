From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 10:42:42 +0000
Message-ID: <506150.rc3078861254@nixpkgs.nixlore.dev>
In-Reply-To: <506150.r4105261195@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.r4105261195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3078861254
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-env/package.nix b/pkgs/by-name/mp/mpm-env/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  versionCheckHook,
> +  buildFHSEnv,
> +}:
> +let
> +  # skip version check hook by default for successful NixOS build
> +  mpmNoHook = mpm.override {
> +    doVersionCheckHook = false;
> +  };

Note that this disabled hook is replaced by the same hook applied to the wrapped binary, so the version check remains.
