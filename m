From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Mon, 28 Sep 2026 15:25:36 +0000
Message-ID: <553394.rc4123968419@nixpkgs.nixlore.dev>
In-Reply-To: <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4123968419
X-GitHub-Login: jtojnar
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

This is a feature option that defaults to `auto` so it will be enabled automatically by `-Dauto_features` in our Meson setup hook.
