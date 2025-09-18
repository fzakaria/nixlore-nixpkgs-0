From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rido: init at 0.6.0
Date: Thu, 18 Sep 2025 16:57:51 +0000
Message-ID: <443904.rc2360310062@nixpkgs.nixlore.dev>
In-Reply-To: <443904.rc2357062799@nixpkgs.nixlore.dev>
References: <443904@nixpkgs.nixlore.dev> <443904.rc2357062799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443904#discussion_r2360310062
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rido/package.nix b/pkgs/by-name/ri/rido/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  openssl,
> +  pkg-config,

I gave it a try. However, as the upstream project does not easily allow configuring the TLS implementation, it was harder than expected..

Only patching the used features of the `reqwest` crate does not work.
As its dependencies are changing dependent on the used features.
This requires a change in the Cargo.lock file..

So for now, I removed the superfluous lines as you recommended.
