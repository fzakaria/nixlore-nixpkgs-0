From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_8{,-headless,-full}: init at 8.0
Date: Fri, 22 Aug 2025 22:17:13 +0000
Message-ID: <435958.rc2294844626@nixpkgs.nixlore.dev>
In-Reply-To: <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
References: <435958@nixpkgs.nixlore.dev> <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435958#discussion_r2294844626
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -108,6 +109,7 @@
>    withNvdec ? withHeadlessDeps && withNvcodec,
>    withNvenc ? withHeadlessDeps && withNvcodec,
>    withOpenal ? withFullDeps, # OpenAL 1.1 capture support
> +  withOpenapv ? withHeadlessDeps && stdenv.hostPlatform.isLinux && lib.versionAtLeast version "8.0", # OpenAPV encoding support

This also builds fine on darwin (tested on aarch64-darwin).

```suggestion
  withOpenapv ? withHeadlessDeps && lib.versionAtLeast version "8.0", # OpenAPV encoding support
```
