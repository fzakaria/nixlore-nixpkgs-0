From: "vollate" <vollate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-singbox: 1.23.2 -> 1.25.4
Date: Mon, 29 Jun 2026 18:16:42 +0000
Message-ID: <529168.rc3493811223@nixpkgs.nixlore.dev>
In-Reply-To: <529168.rc3441877961@nixpkgs.nixlore.dev>
References: <529168@nixpkgs.nixlore.dev> <529168.rc3441877961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529168#discussion_r3493811223
X-GitHub-Login: vollate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
> @@ -86,10 +86,11 @@ in
>  
>  buildGo126Module {
>    inherit pname version src;
> +  doCheck = false;

  I removed `doCheck = false`.

  The original reason for disabling checks was a non-fatal warning from the default `buildGoModule` check path with this package's custom Wails build phase. Since
  it does not cause a build failure, I decided not to special-case it and left the default check behavior enabled.

  The package was also updated to upstream v1.25.4.
