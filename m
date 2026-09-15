From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Tue, 15 Sep 2026 15:31:29 +0000
Message-ID: <551844.rc4017369061@nixpkgs.nixlore.dev>
In-Reply-To: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r4017369061
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -112,8 +112,30 @@
>    guiSupport ? false,
>    gst-plugins-bad,
>    apple-sdk_gstreamer,
> +  libexif,
> +  libltc,
> +  # disabled by default for now to reduce closure size
> +  vulkanSupport ? false && stdenv.hostPlatform.isLinux,

```suggestion
  vulkanSupport ? hostPlatform.isLinux,
```
Imo we can afford this. Flipping this to enabled costs as 12MiB in closure, this is imo acceptable. Especially considering what a dump gst-bad already is. Using `glslang` instead of `shaderc` is basically the same size, either is well within the acceptable range. The cost of having hard-to-test flags in the override interface is likely higher than these 12MiB.
