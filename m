From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musializer: init at alpha2
Date: Fri, 08 Aug 2025 21:28:23 +0000
Message-ID: <431986.rc2264016781@nixpkgs.nixlore.dev>
In-Reply-To: <431986.patch.558611a52d2c@nixpkgs.nixlore.dev>
References: <431986@nixpkgs.nixlore.dev> <431986.patch.558611a52d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431986#discussion_r2264016781
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musializer/package.nix b/pkgs/by-name/mu/musializer/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/musializer.c \
> +      --replace-fail './resources/logo' "$out/share/logo"
> +
> +    substituteInPlace src/plug.c \
> +      --replace-fail './resources/fonts' "$out/share/fonts" \
> +      --replace-fail './resources/shaders' "$out/share/shaders"

Could it be a good idea to substitute `./resources/` directly? (that way it would able all 3 with the same match)
