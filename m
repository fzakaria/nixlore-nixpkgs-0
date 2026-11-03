From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] treewide: use cacert setup hook
Date: Tue, 03 Nov 2026 13:57:19 +0000
Message-ID: <582104.rc4455644947@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104#discussion_r4455644947
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
> @@ -41,11 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      cargo-c
>      pkg-config
> +    cacert

`upki` only needs `cacert` during the `checkPhase`, so this should be put into `nativeCheckInputs` instead.
