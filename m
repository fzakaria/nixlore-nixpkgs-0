From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tukai: init at 0.2.3
Date: Mon, 18 Aug 2025 03:10:06 +0000
Message-ID: <434554.rc2281204264@nixpkgs.nixlore.dev>
In-Reply-To: <434554.patch.62674262590c@nixpkgs.nixlore.dev>
References: <434554@nixpkgs.nixlore.dev> <434554.patch.62674262590c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434554#discussion_r2281204264
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tukai/package.nix b/pkgs/by-name/tu/tukai/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cargoHash = "sha256-1V1DrewPGDJWmOoYdtK1HS/t83zFac/tgatfDTKxAmA=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # tukai requires user’s local data directory, otherwise it'll try to
> +  # access /tmp and fail with "Permission denied (os error 13)" while
> +  # running tests
> +  env.HOME = "tests";

may want `writableTmpDirAsHomeHook` instead?
