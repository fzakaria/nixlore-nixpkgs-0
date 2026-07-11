From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix build without PulseAudio support
Date: Sat, 11 Jul 2026 20:05:05 +0000
Message-ID: <529290.c4948580945@nixpkgs.nixlore.dev>
In-Reply-To: <529290@nixpkgs.nixlore.dev>
References: <529290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529290#issuecomment-4948580945
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only does this change date back to 8391241e0c90c8e5ee90d86d6cc1c9146e575768, 8391241e0c90c8e5ee90d86d6cc1c9146e575768 was literally the commit that broke it. Attempting to build the fixup commit that immediately followed (5f53fddf1ef784e2279bd4236c9f7566a038e89c) fails with:

```
[11702/21910] CXX obj/media/media/video_cadence_estimator.o
[11703/21910] CXX obj/gpu/ipc/client/ipc_client_sources/gpu_channel_host.o
[11704/21910] CXX obj/media/media/vp9_compressed_header_parser.o
[11705/>
FAILED: obj/media/audio/audio/audio_manager_alsa.o 
g++ -MMD -MF obj/media/audio/audio/audio_manager_alsa.o.d -DV8_DEPRECATION_WARNINGS -DENABLE_MDNS=1 -DENABLE_NOTIFICATIONS -DENABLE_PEPPER_CDMS -DENABLE_PLUGINS=1 -DENABLE_PDF=1 -DENABLE_PRINTING=1 -DENABLE_BASIC>
In file included from ../../media/audio/alsa/audio_manager_alsa.cc:28:0:
../../media/audio/pulse/audio_manager_pulse.h:8:30: fatal error: pulse/pulseaudio.h: No such file or directory
compilation terminated.
ninja: build stopped: subcommand failed.
```

And the same happens when trying to build `chromium` with `pulseSupport = false;` and picking random releases between `17.03` and now.

This obscure and broken override will be able to celebrate its 10th anniversary this November.

If you are looking for a small system closure or trying to reduce your attack surface, then `chromium` is the wrong pick. The latest major stable release alone included 433 security fixes[^1].

Without getting into this even further: No. I'll open a PR that removes this override soon.

[^1]: https://chromereleases.googleblog.com/2026/06/stable-channel-update-for-desktop_0175352312.html
