From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Wed, 12 Aug 2026 11:57:22 +0000
Message-ID: <548899.rc3766165500@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.51c7e7598539@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.51c7e7598539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3766165500
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisbloom/package.nix b/pkgs/by-name/re/redisbloom/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "ARCH=${
> +      with stdenv.hostPlatform;
> +      if isAarch64 then
> +        "arm64v8"
> +      else if (isx86 || isi686) then
> +        "x64"
> +      else
> +        throw "Unsupported sytem: ${system}"

This may blow up in unexpected ways as it's happening on eval time
