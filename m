From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 14:09:08 +0000
Message-ID: <483842.rc2727754359@nixpkgs.nixlore.dev>
In-Reply-To: <483842.patch.ca7253dfc920@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.patch.ca7253dfc920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2727754359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabridgectl/package.nix b/pkgs/by-name/ya/yabridgectl/package.nix
> @@ -31,7 +32,7 @@ rustPlatform.buildRustPackage {
>      wrapProgram "$out/bin/yabridgectl" \
>        --prefix PATH : ${
>          lib.makeBinPath [
> -          wine # winedump
> +          wine' # winedump

```suggestion
            wineWowPackages.yabridge # winedump
```
since we rename the input, we might as well
