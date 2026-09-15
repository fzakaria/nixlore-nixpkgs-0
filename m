From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcamera: refactor mesonFlags and other improvements
Date: Tue, 15 Sep 2026 18:51:24 +0000
Message-ID: <553394.rc4019116015@nixpkgs.nixlore.dev>
In-Reply-To: <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev> <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394#discussion_r4019116015
X-GitHub-Login: GrimmTheShrimp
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

```suggestion
    changelog = "https://gitlab.freedesktop.org/camera/libcamera/-/tags/${finalAttrs.src.tag}";
```

a) `finalAttrs.src.rev` doesn't exist anymore
b) The libcamera.org link just redirects to a freedesktop gitlab login page
