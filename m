From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: fix agent startup on Linux
Date: Tue, 17 Nov 2026 10:19:08 +0000
Message-ID: <589441.rc4598186054@nixpkgs.nixlore.dev>
In-Reply-To: <589441.patch.bc6df77af83a@nixpkgs.nixlore.dev>
References: <589441@nixpkgs.nixlore.dev> <589441.patch.bc6df77af83a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589441#discussion_r4598186054
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
> @@ -27,9 +30,32 @@ buildVscode {
>    libraryName = "antigravity-ide";
>    iconName = "antigravity-ide";
>  
> -  src = fetchurl { inherit (source) url sha256; };
> +  src =
> +    if hostPlatform.isLinux then

i'll check tomorrow, it might also work on darwin, although predownloaded agy would work on darwin as well
