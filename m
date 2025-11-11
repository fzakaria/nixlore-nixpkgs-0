From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmapautomator: init at 0-unstable-2021-04-10
Date: Tue, 11 Nov 2025 23:09:44 +0000
Message-ID: <460296.rc2516104805@nixpkgs.nixlore.dev>
In-Reply-To: <460296.patch.21e97ade9aef@nixpkgs.nixlore.dev>
References: <460296@nixpkgs.nixlore.dev> <460296.patch.21e97ade9aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460296#discussion_r2516104805
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmapautomator/package.nix b/pkgs/by-name/nm/nmapautomator/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  pkgs,
> +  nmap,
> +  coreutils,
> +  gawk,
> +  nix-update-script,
> +  withFullDeps ? true,

Not a blocker, but it looks like the dependencies enabled by this option include unfree packages, which in my opinion should not be the default. If you prefer not to change this default to `false`, perhaps you could split this option into something like `withCommonDeps ? true` (which only adds free packages) and `withFullDeps ? false` (which implies `withCommonDeps` and also allows unfree packages).
