From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sat, 08 Aug 2026 21:06:37 +0000
Message-ID: <443747.rc3741651951@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc3186399582@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc3186399582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r3741651951
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace README.md \
> +      --replace-warn 'DEVEL' '${finalAttrs.version}'
> +
> +    substituteInPlace src/gophernicus.h \
> +      --replace-fail 'SAFE_PATH    "/usr/bin:/bin"' 'SAFE_PATH    "/usr/bin:/bin:/run/gophernicus/bin"'
> +

I forgot why I did this but I agree that it seems silly, please disregard
