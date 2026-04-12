From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Sun, 12 Apr 2026 16:04:25 +0000
Message-ID: <501591.rc3069703854@nixpkgs.nixlore.dev>
In-Reply-To: <501591.rc3069606307@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev> <501591.rc3069606307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#discussion_r3069703854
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

I do see that you're replacing the wrapper, (sorry for the confusing wording earlier) I just think that you shouldn't be wrapping it at all in the unwrapped package. It's generally acceptable for the unwrapped version of the package to not be fully usable, from what I understand.

Unless there's a reason that the unwrapped version would be used instead of the wrapped version by the end user?
