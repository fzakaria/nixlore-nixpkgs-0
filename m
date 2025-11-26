From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add optional FFmpeg support
Date: Wed, 26 Nov 2025 12:31:46 +0000
Message-ID: <463682.rc2564824087@nixpkgs.nixlore.dev>
In-Reply-To: <463682.patch.807b6e921f66@nixpkgs.nixlore.dev>
References: <463682@nixpkgs.nixlore.dev> <463682.patch.807b6e921f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463682#discussion_r2564824087
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
> @@ -29,6 +30,8 @@
>    vulkan-loader,
>  
>    withSDL ? true,
> +
> +  withFFmpegSupport ? false,
>  }:
>  
>  assert metalSupport -> stdenv.hostPlatform.isDarwin;

https://github.com/ggml-org/whisper.cpp/blob/master/CMakeLists.txt#L84

`assert withFFmpegSupport -> stdenv.hostPlatform.isLinux`
