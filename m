From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Fri, 15 Aug 2025 18:31:08 +0000
Message-ID: <432183.rc2279646658@nixpkgs.nixlore.dev>
In-Reply-To: <432183.rc2273166703@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.rc2273166703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2279646658
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galaxy-dummy-service_0_2_0/package.nix b/pkgs/by-name/ga/galaxy-dummy-service_0_2_0/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "galaxy-dummy-service";
> +  inherit (comet) version src;
> +  sourceRoot = "${finalAttrs.src.name}/dummy-service";
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgsCross.mingwW64.buildPackages.gcc

The answer I got in the Nix Cross matrix channel is that because it depends on the win32 API, this is probably the way to do it.
