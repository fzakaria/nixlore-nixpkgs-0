From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Tue, 14 Apr 2026 20:33:22 +0000
Message-ID: <506150.rc3082267407@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3082267407
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-env/package.nix b/pkgs/by-name/mp/mpm-env/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +let
> +  # skip version check hook by default for the unwrapped build to succeed
> +  mpmNoHook = mpm.overrideAttrs {
> +    doInstallCheck = false;
> +  };
> +in
> +buildFHSEnv {
> +  name = "${mpmNoHook.name}-env";

Why use `name` over `pname`?
