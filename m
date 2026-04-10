From: "EdwinLeeford" <EdwinLeeford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Fri, 10 Apr 2026 23:47:36 +0000
Message-ID: <474696.c4227363507@nixpkgs.nixlore.dev>
In-Reply-To: <474696@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#issuecomment-4227363507
X-GitHub-Login: EdwinLeeford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it couldn't find the audio libraries so there was no audio. This seems to fix it for me but I'm not sure this is the best way to do this.
>
> ```nix
> qtWrapperArgs = [
>   "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [libpulseaudio pipewire]}"
> ];
> ```
Audio is also broken for me in the "raw" shadps4 package.
```
[Lib.AudioOut] <Error> (MOMainThread) sdl_audio_out.cpp:275 OpenDevice: Failed to create SDL audio stream: Audio subsystem is not initialized
[Lib.AudioOut] <Error> (MOMainThread) sdl_audio_out.cpp:67 SDLPortBackend: Failed to initialize SDL audio backend
```
I used steam-run as a workaround but a similar fix could possibly solve this.
