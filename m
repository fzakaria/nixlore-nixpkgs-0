From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: build from source
Date: Mon, 13 Apr 2026 00:03:29 +0000
Message-ID: <509333.rc3070369007@nixpkgs.nixlore.dev>
In-Reply-To: <509333.patch.a8853705c896@nixpkgs.nixlore.dev>
References: <509333@nixpkgs.nixlore.dev> <509333.patch.a8853705c896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509333#discussion_r3070369007
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfr/package.nix b/pkgs/by-name/cf/cfr/package.nix
> @@ -1,39 +1,50 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://www.benf.org/other/cfr/cfr_${finalAttrs.version}.jar";
> -    sha256 = "sha256-9obo897Td9e8h9IWqQ6elRLfQVbnWwbGVaFmSK6HZbI=";
> +  src = fetchFromGitHub {
> +    owner = "leibnitz27";
> +    repo = "cfr";
> +    tag = version;

You should continue to use `finalAttrs.version`, especially since it was being used before.
