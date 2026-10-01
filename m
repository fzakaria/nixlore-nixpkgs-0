From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Thu, 01 Oct 2026 18:27:49 +0000
Message-ID: <553394.rc4158981901@nixpkgs.nixlore.dev>
In-Reply-To: <553394.rc4123968419@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.rc4123968419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4158981901
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,36 +117,43 @@ stdenv.mkDerivation rec {
> [...]
> +      qcam = withQcam;
> +      apps-output-dng = withQcam;
> +      cam-output-sdl2 = withQcam;
> +      cam-jpeg = withQcam;
> +      softisp-gpu = withSoftispGPU;
> +      libunwind = false;
> +      libdw = false;
> +      lc-compliance = true;

Thanks, that is good to know!

I remain not entirely convinced though, since that in itself depends on the feature remaining to have `auto` as the default value, as you say. Also, I'd argue that explicitly enabling a feature often has inherent value since it documents the fact the something is built as a conscious decision, which helps when navigating a meson options file you haven't seen before.
Also, projects like to add options over time, which means that just because a feature is auto-enabled does not necessarily mean that is the decision we want.

In this case, the explicit enable documents that we indeed want to build `lc-compliance`, something about which I was personally confused about when I first viewed the meson options.

Overall, this is guided by my personal subjective impression that lots of our package definitions implicitly enable features they probably shouldn't.
Case in point: Lots of packages have `doCheck` disabled for some reason or another while simultaneously auto-enabling some `tests` feature, needlessly bloating build time and sometimes even build input/check inputs. In some cases, making the tests feature depend on `doCheck` shaved multiple minutes off the build time on my system.
