From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnissa-horizon-client: 2605 -> 2606
Date: Tue, 15 Sep 2026 05:05:57 +0000
Message-ID: <559544.c5675045865@nixpkgs.nixlore.dev>
In-Reply-To: <559544@nixpkgs.nixlore.dev>
References: <559544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559544#issuecomment-5675045865
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mhutter Hi!

Sound playback from Horizon Client doesn't work on NixOS (no audio from remote desktop), while microphone works fine.

In horizon-protocol-*.log:

`SOUNDPIPEWIRE: SoundLoadPipewire: Failed to load PipeWire library: libpipewire-0.3.so.0`

And in `wpctl status`, the Streams section only showed the input stream from RTAV
(input_MONO from the microphone), but no output stream (output_FL/output_FR) from
horizon-protocol or PulseAudioOutDaemon — the client never created a playback
stream at all.

After running strace I found the cause — the client can't find libpipewire:

```
openat("/usr/lib/omnissa/libpipewire-0.3.so") = ENOENT
openat("/nix/store/...-omnissa-horizon-files-2606/lib/omnissa/libpipewire-0.3.so") = ENOENT
openat("/nix/store/...-glibc/lib/libpipewire-0.3.so") = ENOENT
```

The library lives in the Nix store and is not in any path the binary searches.

Workaround — add pipewire to the wrapper's LD_LIBRARY_PATH via overlay:

```
    (final: prev:
      let
        pipewirePath = final.lib.makeLibraryPath [ final.pipewire ];

        original = builtins.readFile
          "${prev.path}/pkgs/by-name/om/omnissa-horizon-client/package.nix";

        patched = builtins.replaceStrings
          [
            "  makeWrapper,\n  opensc,"
            "--suffix LD_LIBRARY_PATH : \"$out/lib/omnissa/horizon/crtbora:$out/lib/omnissa\""
            "          pcsclite\n          pixman"
          ]
          [
            "  makeWrapper,\n  opensc,\n  pipewire,"
            "--suffix LD_LIBRARY_PATH : \"$out/lib/omnissa/horizon/crtbora:$out/lib/omnissa:${pipewirePath}\""
            "          pcsclite\n          pipewire\n          pixman"
          ]
          original;

        patchedFile = prev.writeText "omnissa-horizon-client-patched.nix" patched;
      in
      {
        omnissa-horizon-client = prev.callPackage patchedFile {};
      }
    )

```
After this sound works.

Would it make sense to add pipewire to LD_LIBRARY_PATH (and targetPkgs) directly in nixpkgs?
