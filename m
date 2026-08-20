From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Thu, 20 Aug 2026 16:39:09 +0000
Message-ID: <481112.rc3823509230@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc3731800864@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc3731800864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3823509230
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -718,8 +307,19 @@ stdenv.mkDerivation rec {
>    ++ lib.optionals xenPvhSupport [
>      "--with-platform=xen_pvh"
>      "--target=${xenPvhSystemsBuild.${stdenv.hostPlatform.system}.target}"
> +  ]
> +  ++ lib.optionals corebootSupport [
> +    "--with-platform=coreboot"
> +    "--enable-boot-time" # Log boot times. Might be useful for debugging loading issues.
>    ];

I have pushed a commit to this PR to fix this: https://github.com/NixOS/nixpkgs/pull/481112/commits/eac3b505ee1fe1eb3301bb2bab5a0be62a49488c

PTAL @siraben @hustlerone
