From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Mon, 22 Jun 2026 09:56:03 +0000
Message-ID: <514056.rc3451289494@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446400385@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446400385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3451289494
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
> @@ -104,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru = {
> -    updateScript = directoryListingUpdater { };
> +    updateScript = directoryListingUpdater { odd-unstable = true; };
>    };
>  
>    meta = {

It's not really broken and will continue to work fine in the near future, so it feels a bit wrong to mark it broken at this point. I previously tried to add a warning because that intuitively felt correct, but apparently it's not really possible to add a warning to a (somewhat widely) used dependency since the CI will complain loudly and fail.
