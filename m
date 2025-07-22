From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cjdns: 21.4 -> 22.1
Date: Tue, 22 Jul 2025 23:36:37 +0000
Message-ID: <426168.rc2224015661@nixpkgs.nixlore.dev>
In-Reply-To: <426168.patch.4b5c5664cc66@nixpkgs.nixlore.dev>
References: <426168@nixpkgs.nixlore.dev> <426168.patch.4b5c5664cc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426168#discussion_r2224015661
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cj/cjdns/package.nix b/pkgs/by-name/cj/cjdns/package.nix
> @@ -16,39 +15,44 @@
> [...]
>    };
>  
>    patches = [
>      (replaceVars ./system-libsodium.patch {
>        libsodium_include_dir = "${libsodium.dev}/include";
>      })
> +    # Remove mkpasswd since it is failing the build
> +    (fetchpatch2 {

isn't using `fetchpatch` enough?
