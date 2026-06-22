From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Mon, 22 Jun 2026 12:18:50 +0000
Message-ID: <514056.rc3452117643@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446488579@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446488579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3452117643
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
> @@ -135,7 +135,7 @@ assert lib.assertMsg (invalidPlugins == [ ])
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gst-plugins-rs";
> -  version = "0.14.4";
> +  version = "0.15.2";

I still seem to get issues here:
```
gst-plugins-rs> Installing gst-webrtc-signalling-server to /nix/store/mgpyc7698lhblk66535wyadnriyg6j0q-gst-plugins-rs-0.15.2/bin
gst-plugins-rs> install: missing file operand
gst-plugins-rs> Try 'install --help' for more information.
```
rerunning to make sure this wasn't a flake, but gst-rs is indeed being very weird. Splitting it out might help to get this PR unblocked, i am currently looking into the python test.
