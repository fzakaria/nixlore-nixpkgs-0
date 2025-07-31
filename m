From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libhsts: fix build with gettext 0.25.0, adopt; wget2: fix build with gettext 0.25.0
Date: Thu, 31 Jul 2025 18:18:52 +0000
Message-ID: <429170.rc2246079614@nixpkgs.nixlore.dev>
In-Reply-To: <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
References: <429170@nixpkgs.nixlore.dev> <429170.patch.483a4853a57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429170#discussion_r2246079614
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhsts/package.nix b/pkgs/by-name/li/libhsts/package.nix
> @@ -9,28 +9,38 @@
> [...]
>  let
> -  chromium_version = "90.0.4417.1";
> +  chromium_version = "140.0.7324.1";
>  
>    hsts_list = fetchurl {
>      url = "https://raw.github.com/chromium/chromium/${chromium_version}/net/http/transport_security_state_static.json";
> -    sha256 = "09f24n30x5dmqk8zk7k2glcilgr27832a3304wj1yp97158sqsfx";
> +    hash = "sha256-XV3yZA3Ai4It7S/y4V0h+UtKm8SXm6x1hlITD7jGY9I=";

in the update.sh file ` -e "0,/sha256/s/sha256 = \".*\"/sha256 = \"$sha256\"/" \` needs to be `hash` and nix-prefetch-url commands needs to be changed as well.

optionally passthru.updateScript can be linked to update.sh
