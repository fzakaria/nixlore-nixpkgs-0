From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Sun, 12 Apr 2026 14:42:44 +0000
Message-ID: <501591.rc3069606307@nixpkgs.nixlore.dev>
In-Reply-To: <501591.patch.411c45caa46d@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.patch.411c45caa46d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3069606307
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itgmania/unwrapped.nix b/pkgs/by-name/it/itgmania/unwrapped.nix
> @@ -0,0 +1,105 @@
> [...]
> +  cmakeFlags = [
> +    "-DWITH_FULL_RELEASE=on"
> +    "-DWITH_NIGHTLY_RELEASE=off"
> +  ]
> +  ++ lib.optionals (!stdenv.hostPlatform.isx86) [ "-DWITH_MINIMAID=off" ];
> +
> +  postInstall = ''
> +    makeWrapper $out/itgmania/itgmania $out/bin/itgmania \

It seems like you're wrapping it twice here, is that intended?
