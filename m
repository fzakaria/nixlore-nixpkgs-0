From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpegthumbnailer: use absolute path in thumbnailer file
Date: Fri, 17 Jul 2026 11:39:24 +0000
Message-ID: <542910.rc3602824526@nixpkgs.nixlore.dev>
In-Reply-To: <542910.patch.fdcac1710fcf@nixpkgs.nixlore.dev>
References: <542910@nixpkgs.nixlore.dev> <542910.patch.fdcac1710fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542910#discussion_r3602824526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
> @@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      substituteInPlace $out/share/thumbnailers/ffmpegthumbnailer.thumbnailer \
>        --replace-fail '=ffmpegthumbnailer' "=$out/bin/ffmpegthumbnailer"
> +    substituteInPlace $out/share/thumbnailers/ffmpegthumbnailer-audio.thumbnailer \
> +      --replace-fail '=ffmpegthumbnailer' "=$out/bin/ffmpegthumbnailer"

```suggestion
    substituteInPlace $out/share/thumbnailers/ffmpegthumbnailer{,-audio}.thumbnailer \
      --replace-fail '=ffmpegthumbnailer' "=$out/bin/ffmpegthumbnailer"
```
