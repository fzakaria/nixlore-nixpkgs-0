From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: migrate to finalAttrs
Date: Thu, 04 Jun 2026 21:21:23 +0000
Message-ID: <528073.rc3358973214@nixpkgs.nixlore.dev>
In-Reply-To: <528073.patch.f318c1347f17@nixpkgs.nixlore.dev>
References: <528073@nixpkgs.nixlore.dev> <528073.patch.f318c1347f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528073#discussion_r3358973214
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
> @@ -52,128 +52,131 @@
> [...]
> -    license = lib.licenses.unfree;
> -    platforms = lib.platforms.linux;
> -    maintainers = with lib.maintainers; [ ymatsiuk ];
> -    mainProgram = "appgate";
> -  };
> -}
> +stdenv.mkDerivation (
> +  finalAttrs:

why move `let deps = ` inside `mkDerivation`?

(don't have a strong opinion on that, just asking)

Other than that, LGTM
