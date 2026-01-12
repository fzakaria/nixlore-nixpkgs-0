From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gancio: fix build by pinning nodejs
Date: Mon, 12 Jan 2026 15:24:05 +0000
Message-ID: <479380.rc2682753563@nixpkgs.nixlore.dev>
In-Reply-To: <479380.patch.264741c191a6@nixpkgs.nixlore.dev>
References: <479380@nixpkgs.nixlore.dev> <479380.patch.264741c191a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479380#discussion_r2682753563
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gancio/package.nix b/pkgs/by-name/ga/gancio/package.nix
> @@ -17,6 +18,14 @@
>    nix-update-script,
>  }:
>  
> +let
> +  # The latest nodejs is always used in yarn, leading to build issues when it's
> +  # different from the pinned one.
> +  yarnConfigHook' = yarnConfigHook.override {

Could you also add this to `pkgs/by-name/ga/gancio/plugin-telegram-bridge/default.nix` for consistency?
