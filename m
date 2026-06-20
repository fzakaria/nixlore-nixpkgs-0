From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Sat, 20 Jun 2026 13:09:10 +0000
Message-ID: <514056.rc3446400385@nixpkgs.nixlore.dev>
In-Reply-To: <514056.patch.59c13e1be6d4@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.patch.59c13e1be6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3446400385
X-GitHub-Login: GrimmTheShrimp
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

Maybe set `meta.broken = true;` with a comment explaining gst vaapi is deprecated? That'd be loud, but also means it wouldn't be cached anymore. I guess this is another case where we'd want `meta.problems`, but https://github.com/NixOS/nixpkgs/issues/523712is a thing.
