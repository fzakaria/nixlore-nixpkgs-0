From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Tue, 18 Aug 2026 18:28:29 +0000
Message-ID: <551844.rc3806824313@nixpkgs.nixlore.dev>
In-Reply-To: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r3806824313
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -112,8 +112,30 @@
> [...]
> +  shaderc,
> +  libxkbcommon,
> +  # disabled by default for now to reduce closure size
> +  onnxSupport ? false && lib.meta.availableOn stdenv.hostPlatform onnxruntime,
> +  onnxruntime,
> +  # build additional plugins that are rarely used
> +  # transitional flag until we move to a gst-plugins-rs style plugin selection system
> +  enableAdditionalPlugins ? false,

We may want to enable this in the passthru.tests for full
