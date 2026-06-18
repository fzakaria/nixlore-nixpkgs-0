From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: disable cuda-llvm support on Darwin
Date: Thu, 18 Jun 2026 01:08:10 +0000
Message-ID: <531960.rc3432382715@nixpkgs.nixlore.dev>
In-Reply-To: <531960.rc3432253168@nixpkgs.nixlore.dev>
References: <531960@nixpkgs.nixlore.dev> <531960.rc3432253168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531960#discussion_r3432382715
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -59,7 +59,7 @@
>    withChromaprint ? withFullDeps, # Audio fingerprinting
>    withCodec2 ? withFullDeps, # codec2 en/decoding
>    withCuda ? withFullDeps && withNvcodec,
> -  withCudaLLVM ? withHeadlessDeps,
> +  withCudaLLVM ? withHeadlessDeps && !stdenv.hostPlatform.isDarwin,

I added a comment that Cuda isn’t supported on Darwin. I wasn’t sure whether to explain the unwrapped compiler part or not. I’m trying trying to follow the style of the other comments in this part, which tend to be brief.
