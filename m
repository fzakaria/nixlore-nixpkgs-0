From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add optional FFmpeg support
Date: Tue, 25 Nov 2025 11:18:20 +0000
Message-ID: <463682.rc2559608262@nixpkgs.nixlore.dev>
In-Reply-To: <463682.patch.807b6e921f66@nixpkgs.nixlore.dev>
References: <463682@nixpkgs.nixlore.dev> <463682.patch.807b6e921f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463682#discussion_r2559608262
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
> @@ -146,6 +150,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
>      (cmakeBool "GGML_METAL" true)
>      (cmakeBool "GGML_METAL_EMBED_LIBRARY" true)
> +  ]
> +  ++ optionals withFFmpegSupport [
> +    (cmakeFeature "WHISPER_FFMPEG" "yes")

You want to have no rebuilds?

```suggestion
    (cmakeBool "WHISPER_FFMPEG" withFFmpegSupport)
```
