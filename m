From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Sat, 23 May 2026 16:32:12 +0000
Message-ID: <521960.rc3293135323@nixpkgs.nixlore.dev>
In-Reply-To: <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.patch.73164ed021c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3293135323
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -36,12 +42,9 @@ let
> [...]
> -    libx11
> -    libGLU
> -    libGL
>      ffmpeg
> -  ];
> -
> +  ]
> +  ++ linuxLibs;

I find this pattern a bit surprising, as it will make it potentially harder to port to other platforms besides darwin and linux. I tend to use something like this:


```suggestion
sharedLibs = [
portaudio
freetype
@@ -36,43 +42,76 @@
sqlite
lua
zlib
ffmpeg
  ]
  ++ lib.optionals stdenv.isLinux [
    libx11
    libGLU
    libGL
  ];;
```

and just declare the platform specific dependencies inline and with a positive condition.
