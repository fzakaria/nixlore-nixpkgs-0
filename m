From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Thu, 21 May 2026 16:36:23 +0000
Message-ID: <521962.rc3282803627@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3282803627
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -38,14 +39,17 @@ buildDotnetModule rec {
> [...]
> +  ]
> +  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
> +    copyDesktopItems
>    ];
>  
>    runtimeDeps = [
>      ffmpeg
> -    alsa-lib

This is needed (at least on Linux):
```console
Unhandled exception. NUnit.Framework.AssertionException: Bass did not provide any audio devices.                                                                                                                  
   at osu.Framework.Logging.ThrowingTraceListener.Fail(String message)                                                                                                                                            
   at System.Diagnostics.TraceInternal.Fail(String message)                                                                                                                                                       
   at osu.Framework.Audio.AudioManager.syncAudioDevices()                                                                                                                                                         
   at osu.Framework.Audio.AudioManager..ctor(AudioThread audioThread, ResourceStore`1 trackStore, ResourceStore`1 sampleStore, FrameworkConfigManager config)                                                     
```

On this PR the game works without `alsa-lib`, but in after rebasing on top of master (which includes https://github.com/NixOS/nixpkgs/pull/522174 where upstream defaulted to SDL 3), it crashes with the above error.

Maybe we should include `SDL` instead of `alsa-lib`?
Edit: I quickly tried replacing `alsa-lib` with `SDL` but the same problem happens, either more changes to the build script are needed or we need to keep `alsa-lib`.
