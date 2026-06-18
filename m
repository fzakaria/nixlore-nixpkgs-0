From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: disable cuda-llvm support on Darwin
Date: Thu, 18 Jun 2026 00:23:23 +0000
Message-ID: <531960.rc3432253168@nixpkgs.nixlore.dev>
In-Reply-To: <531960.patch.c214e8a812e8@nixpkgs.nixlore.dev>
References: <531960@nixpkgs.nixlore.dev> <531960.patch.c214e8a812e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531960#discussion_r3432253168
X-GitHub-Login: Atemu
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

Nit: I'd prefer a comment briefly explaining why this needs to be disabled on Darwin.
