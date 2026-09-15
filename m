From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Tue, 15 Sep 2026 15:39:55 +0000
Message-ID: <551844.rc4017457035@nixpkgs.nixlore.dev>
In-Reply-To: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r4017457035
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -112,8 +112,30 @@
> [...]
> +  google-cloud-cpp,
> +  crc32c, # from google-cloud-cpp
> +  tinyalsa,
> +  vo-amrwbenc,
>  }:
>  
> +let
> +  vaSupport = gst-plugins-base.waylandEnabled && lib.meta.availableOn stdenv.hostPlatform libva;

this is technically a slight change in behavior (not gated on linux in gst-bad anymore), but considering `waylandEnabled` in base is gated on linux this is fine i think. In fact, this seems more correct to me than the old version.
