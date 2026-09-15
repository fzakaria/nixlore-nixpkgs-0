From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Tue, 15 Sep 2026 15:37:26 +0000
Message-ID: <551844.rc4017432664@nixpkgs.nixlore.dev>
In-Reply-To: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r4017432664
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -151,6 +173,10 @@ stdenv.mkDerivation (finalAttrs: {
>      gstreamer # for gst-tester-1.0
>      gobject-introspection
>    ]
> +  ++ lib.optionals vulkanSupport [
> +    # alternative: glslang
> +    shaderc

Note: `shaderc` also adds `glslang`, so technically `glslang` will produce the smaller closure:
https://github.com/NixOS/nixpkgs/blob/ef34387ddd751e1ab8857adf4676492d32eb24ec/pkgs/by-name/sh/shaderc/package.nix#L58-L60
But i am happy with either. This is a judgement call for you as maintainer, pick whatever you think will be nicer when touching this again.
