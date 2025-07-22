From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cjdns: 21.4 -> 22.1
Date: Tue, 22 Jul 2025 23:39:21 +0000
Message-ID: <426168.rc2224018351@nixpkgs.nixlore.dev>
In-Reply-To: <426168.patch.4b5c5664cc66@nixpkgs.nixlore.dev>
References: <426168@nixpkgs.nixlore.dev> <426168.patch.4b5c5664cc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426168#discussion_r2224018351
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cj/cjdns/package.nix b/pkgs/by-name/cj/cjdns/package.nix
> @@ -63,14 +67,26 @@ rustPlatform.buildRustPackage rec {
> [...]
>      homepage = "https://github.com/cjdelisle/cjdns";
>      description = "Encrypted networking for regular people";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ ehmry ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ ehmry ];
> +    platforms = lib.platforms.linux;

this now builds on macos, so let's enable it

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
