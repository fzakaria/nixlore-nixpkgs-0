From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Thu, 01 Oct 2026 16:23:28 +0000
Message-ID: <553394.rc4157822390@nixpkgs.nixlore.dev>
In-Reply-To: <553394.rc4123968419@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.rc4123968419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4157822390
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

I've intentionally added explicit overrides for Meson features in a few packages now (e.g. GStreamer), especially if it's a feature that depends on certain build inputs being present. The rationale is that Meson suddenly not picking up a build input and silently disabling a feature (and vice versa) is a undetected breaking change.
This definitely happens regularly, for example a few packages have a Python binding feature flag that randomly got enabled in the past without ensuring the resulting Python module actually builds or is usable.
