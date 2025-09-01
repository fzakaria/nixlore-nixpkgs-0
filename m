From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: refactor x86_64-linux to use official sources, add update script
Date: Mon, 01 Sep 2025 08:10:49 +0000
Message-ID: <438810.rc2313212354@nixpkgs.nixlore.dev>
In-Reply-To: <438810.rc2312667328@nixpkgs.nixlore.dev>
References: <438810@nixpkgs.nixlore.dev> <438810.rc2312667328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438810#discussion_r2313212354
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix b/pkgs/by-name/wi/widevine-cdm/x86_64-linux.nix
> @@ -1,29 +1,40 @@
> [...]
> -  src = fetchzip {
> -    # The download 404s
> -    url = "https://web.archive.org/web/20250725071306/https://dl.google.com/widevine-cdm/4.10.2891.0-linux-x64.zip";
> -    hash = "sha256-ZO6FmqJUnB9VEJ7caJt58ym8eB3/fDATri3iOWCULRI=";
> -    stripRoot = false;
> +  src = fetchurl {
> +    url = "https://edgedl.me.gvt1.com/edgedl/release2/chrome_component/aclxnidwwkj5di3vduduj2gqpgpq_4.10.2891.0/oimompecagnajdejgnnjijobebaeigek_4.10.2891.0_linux_b4hin3q5s66ws2322cyyfp35lu.crx3";
> +    hash = "sha512-8S/4FRQQmQAO9wJ7QGJg8KUVxUQgm5/oEl6l9N2/WGAdMCIqxBoBPrCkPadrpwQUpK0WYX2fIZ8Zzfx3lNm8lA==";

Using sha512 is totally fine, especially if that's what's used in their lock files.

Using sha256 means having to download the file even before writing the script, just to produce the sha256 digest.
