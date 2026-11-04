From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: forward URLs from desktop entries
Date: Wed, 04 Nov 2026 18:00:00 +0000
Message-ID: <582842.rc4471281046@nixpkgs.nixlore.dev>
In-Reply-To: <582842.patch.3dd90d045ac1@nixpkgs.nixlore.dev>
References: <582842@nixpkgs.nixlore.dev> <582842.patch.3dd90d045ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582842#discussion_r4471281046
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
> @@ -285,7 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    desktopItem = makeDesktopItem {
>      name = pname;
> -    exec = binaryName;
> +    exec = "${binaryName} %U";

The upstream discord tar has `Exec=/usr/bin/discord --url -- %u`


```suggestion
    exec = "${binaryName} --url -- %u";
```
