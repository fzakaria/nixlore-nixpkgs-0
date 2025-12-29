From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.34.3 -> 1.35.0; vaultwarden.webvault: 2025.7.0.0 -> 2025.12.0
Date: Mon, 29 Dec 2025 11:28:27 +0000
Message-ID: <474836.rc2650770485@nixpkgs.nixlore.dev>
In-Reply-To: <474836.rc2650495249@nixpkgs.nixlore.dev>
References: <474836@nixpkgs.nixlore.dev> <474836.rc2650495249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474836#discussion_r2650770485
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -9,16 +9,16 @@
> [...]
> +  version = "2025.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "vaultwarden";
>      repo = "vw_web_builds";
> -    tag = "v${version}";
> -    hash = "sha256-CnVOi4xE0+VFTm0yI4++MBv8w0vgtsRE5E2RwsLojMI=";
> +    rev = "v${version}";

Update script will break. We need to find a better way to extract the tag that is actually used. In the main vaultwarden repo, the style `v2025.12.0` is used, but in the https://github.com/dani-garcia/bw_web_builds repo, `v2025.12.0.0` is used, which is not directly able to be extracted.

The best I can figure out right now, is to use the tag to make a curl request to the Dockerfile in the `wb_web_builds` api, and extract the webvault sha. But this still doesn't give us a proper tag :)
