From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sun, 18 Jan 2026 13:05:40 +0000
Message-ID: <443747.rc2702398968@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2443587101@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2443587101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2702398968
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  gnused,
> +  systemdMinimal,
> +  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,

Right, I think I must have misread it as being used as a build input below. But it's still a reasonable default for whether the package should be build with the `--listener=systemd` flag, no? And then you can explicitly opt out if you want to run it differently?
