From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-dvd-screensaver: Fix build with patch from user
Date: Mon, 16 Nov 2026 21:20:55 +0000
Message-ID: <588625.rc4591742916@nixpkgs.nixlore.dev>
In-Reply-To: <588625.patch.d7d96a798280@nixpkgs.nixlore.dev>
References: <588625@nixpkgs.nixlore.dev> <588625.patch.d7d96a798280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588625#discussion_r4591742916
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
> @@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ obs-studio ];
>  
> +  patches = [
> +    # With fix from user: https://github.com/wimpysworld/obs-dvd-screensaver/pull/6
> +    (fetchpatch {
> +      url = "https://github.com/koffydrop/obs-dvd-screensaver/commit/a5cf0666d4c2403381370de563fbd54362757eea.patch";

For unmerged PRs we need to vendor the patch, as the url is not stable.
