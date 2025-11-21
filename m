From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Fri, 21 Nov 2025 16:09:10 +0000
Message-ID: <463630.rc2550265578@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2549361754@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2549361754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2550265578
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -1,107 +1,111 @@
> [...]
> -
>    passthru = {
>      tests = { inherit (nixosTests) draupnir; };
> -    updateScript = ./update.sh;
> +    updateScript = nix-update-script { };
>    };
>  
> -  meta = with lib; {

`with lib;` is an anti-pattern that messes with some tooling. While it's not *critical* to remove here, its quick and easy to do so. 

See #371862
