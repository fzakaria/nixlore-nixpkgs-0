From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Wed, 19 Aug 2026 11:58:18 +0000
Message-ID: <551844.rc3812724512@nixpkgs.nixlore.dev>
In-Reply-To: <551844.rc3806924906@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.rc3806924906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r3812724512
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -304,104 +361,90 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    wasapi2 = false; # not packaged in nixpkgs as of writing / no Windows support
> +    wpe = false; # required `wpe-webkit` library not packaged in nixpkgs as of writing
> +    wpe2 = false;
> +    gs = enableAdditionalPlugins; # depends on `google-cloud-cpp`
> +    onnx = onnxSupport;
> +    openaptx = true; # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
> +    opencv = opencvSupport; # Reduces rebuild size when `config.cudaSupport = true`
> +    aja = ajaSupport;

Oh yes of course, totally agree, actually I've already eliminated quite a few in this PR but `aja` somehow slipped through the cracks. Done!
