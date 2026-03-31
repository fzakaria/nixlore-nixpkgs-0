From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Tue, 31 Mar 2026 08:34:20 +0000
Message-ID: <504814.rc3014360147@nixpkgs.nixlore.dev>
In-Reply-To: <504814.patch.5d7966d3d48c@nixpkgs.nixlore.dev>
References: <504814@nixpkgs.nixlore.dev> <504814.patch.5d7966d3d48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504814#discussion_r3014360147
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/seshat/default.nix b/pkgs/by-name/el/element-desktop/seshat/default.nix
> @@ -1,74 +1,66 @@
> [...]
> -  pinData = lib.importJSON ./pin.json;
> -
> -in
> -rustPlatform.buildRustPackage (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "seshat-node";
> -  inherit (pinData) version cargoHash;
> +  version = "unstable";

Upstream pins the version to `4.0.1`, let's use that version, too.
