From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Wed, 14 Oct 2026 21:08:34 +0000
Message-ID: <551844.rc4276284052@nixpkgs.nixlore.dev>
In-Reply-To: <551844.rc4017496766@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.rc4017496766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r4276284052
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -420,19 +473,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      };
>  
>      updateScript = directoryListingUpdater { odd-unstable = true; };
>    };
>  
>    meta = {
>      description = "GStreamer Bad Plugins";
> -    mainProgram = "gst-transcoder-1.0";

It was automatically added once because it was the sole executable in bin, but I personally think it does not make sense to use it as mainProgram just because it's the only binary. IMO meta.mainProgram should only be set if the main program is obvious based on the context, not because it happens to be the only executable.
