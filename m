From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub2api: init at 0.2.5
Date: Wed, 16 Sep 2026 08:42:26 +0000
Message-ID: <558711.rc4024119337@nixpkgs.nixlore.dev>
In-Reply-To: <558711.rc4023948590@nixpkgs.nixlore.dev>
References: <558711@nixpkgs.nixlore.dev> <558711.rc4023948590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711#discussion_r4024119337
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub2api/package.nix b/pkgs/by-name/su/sub2api/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    hash = "sha256-kVoUQUHs/KjbkxbJNds9AY13GUbSu+nCX4LJcWFBdYI=";
> +  };
> +
> +  modRoot = "backend";
> +  subPackages = [ "cmd/server" ];
> +  vendorHash = "sha256-V2O7HBFjvq7BzYclTNO6eVZ3IcXl5Kx8PAIKizSPIqk=";
> +
> +  frontend = stdenvNoCC.mkDerivation (frontendAttrs: {

Done — `frontend` now lives in `passthru` and `preBuild` references it via `finalAttrs.passthru.frontend`. The `nix-update` args stay the same (`--subpackage frontend`) and I confirmed it still resolves the subpackage from `passthru`.
