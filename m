From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Sun, 27 Sep 2026 13:19:55 +0000
Message-ID: <553394.rc4115499070@nixpkgs.nixlore.dev>
In-Reply-To: <553394.rc4019116015@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.rc4019116015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4115499070
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -151,16 +163,29 @@ stdenv.mkDerivation rec {
> [...]
> +    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +  };
> +
>    meta = {
>      description = "Open source camera stack and framework for Linux, Android, and ChromeOS";
>      homepage = "https://libcamera.org";
> -    changelog = "https://git.libcamera.org/libcamera/libcamera.git/tag/?h=${src.rev}";
> +    changelog = "https://git.libcamera.org/libcamera/libcamera.git/tag/?h=${finalAttrs.src.rev}";

Yeah, fixed that but pointing at the `releases` page instead of `tags`. I've also added the gitlab page as `meta.downloadPage`.
