From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sat, 18 Jul 2026 20:18:47 +0000
Message-ID: <455683.rc3609122331@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r3609122331
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/libs.nix b/pkgs/by-name/cu/cubyz/libs.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    zig_0_16.hook
> +  ];
> +
> +  zigBuildFlags = [
> +    "-Dtarget=native-linux-musl"

This seems sus: why are we using musl even when building with glibc? If this is intentional could you add a comment above explaining this decision?
