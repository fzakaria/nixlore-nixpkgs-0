From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Sun, 01 Nov 2026 16:41:21 +0000
Message-ID: <574874.rc4436472528@nixpkgs.nixlore.dev>
In-Reply-To: <574874.rc4434709096@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.rc4434709096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4436472528
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,68 +70,144 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +          addDriverRunpath.driverLink
> +          libGL
> +          libpulseaudio
> +          # Uncomment when CEF enables its Speech Dispatcher backend for local
> +          # Web Speech voices; a configured Speech Dispatcher service is also required.
> +          # speechd-minimal
> +        ]
> +      }"

I tested both variants at runtime, including actual TTS playback through Bluetooth headphones.
With the current wrapper, the loader explicitly reports:
file=libpulse.so.0 … dynamically loaded by …/libcef.so
calling init: …/libpulseaudio-17.0/lib/libpulse.so.0
So CEF does load PulseAudio dynamically; its absence from DT_NEEDED is expected.
I also moved libGL and libpulseaudio to runtimeDependencies, keeping only the driver path in the wrapper. TTS still worked, but through a different backend: the audio process loaded libasound_module_pcm_pipewire.so, and PipeWire showed an ALSA stream going to my headphones. libpulse.so.0 was not loaded.
This means PulseAudio is not strictly necessary for working audio on my system, because the ALSA fallback works. However, moving it to runtimeDependencies changes the selected audio backend rather than preserving the existing PulseAudio path.
