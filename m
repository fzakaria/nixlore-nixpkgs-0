From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: backport electron_37 update
Date: Wed, 05 Nov 2025 15:36:07 +0000
Message-ID: <458491.rc2495100046@nixpkgs.nixlore.dev>
In-Reply-To: <458491.patch.b519c9293380@nixpkgs.nixlore.dev>
References: <458491@nixpkgs.nixlore.dev> <458491.patch.b519c9293380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458491#discussion_r2495100046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -55,6 +56,11 @@ buildNpmPackage' rec {
>      ./skip-afterpack-and-aftersign.patch
>      # since out arch doesn't match upstream, we'll generate and use desktop_napi.node instead of desktop_napi.${platform}-${arch}.node
>      ./dont-use-platform-triple.patch
> +
> +    (fetchpatch2 {
> +      url = "https://github.com/bitwarden/clients/commit/cd56d01894c38cf046a7e44dcacc7e0ff2aa2a37.patch?full_index=1";

Lets hope not some other patches are required to make this update work
