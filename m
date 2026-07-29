From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 29 Jul 2026 11:29:04 +0000
Message-ID: <544393.c5117127870@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5117127870
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Using the upstream flake. If you're running it too, are you also getting a warning with the WSI layer?
>
> I'm not using the flake, but I believe that's a false positive since upstream just [hardcodes layer paths](https://github.com/hgaiser/moonshine/blob/cf4194ee356487f5900c8247a1794c93343ed0ac/moonshine-core/src/healthcheck.rs#L964-L965) in the healthcheck. If you `cat /proc/<pid>/maps | grep libmoonshine` on an app running via moonshine, you should see the layer being loaded.

Interesting, I don't see the layer being loaded. I'll be looking into that. Could be a quirk of my [config](https://github.com/keenanweaver/nix-config/blob/dendritic/modules/profiles/gaming/moonshine.nix).
```
Jul 29 06:11:29 nixos-desktop systemd[1]: Started Moonshine game streaming server (Moonlight protocol).
Jul 29 06:11:29 nixos-desktop moonshine[2811]: 2026-07-29T11:11:29.732874Z  WARN moonshine_core::healthcheck:       WSI layer  WARN
Jul 29 06:11:29 nixos-desktop moonshine[2811]:   WSI layer manifest not found.
Jul 29 06:11:29 nixos-desktop moonshine[2811]:   Games will render through XWayland (higher latency, no direct scanout).
Jul 29 06:11:29 nixos-desktop moonshine[2811]:   Build and install from the moonshine-wsi crate.
Jul 29 06:11:29 nixos-desktop moonshine[2811]: 2026-07-29T11:11:29.734236Z  INFO moonshine: Moonshine is ready and waiting for connections.
Jul 29 06:17:14 nixos-desktop moonshine[2811]: 2026-07-29T11:17:14.557327Z  WARN moonshine_core::tls: TLS handshake failed: tls handshake eof
Jul 29 06:17:20 nixos-desktop moonshine[2811]: 2026-07-29T11:17:20.794684Z  WARN moonshine_core::tls: TLS handshake failed: tls handshake eof
Jul 29 06:17:25 nixos-desktop moonshine[2811]: 2026-07-29T11:17:25.702224Z  WARN moonshine_core::tls: TLS handshake failed: tls handshake eof
Jul 29 06:17:26 nixos-desktop moonshine[2811]: 2026-07-29T11:17:26.414947Z  INFO moonshine_core::session::manager: Session initialized successfully, waiting to be launched.
Jul 29 06:17:26 nixos-desktop moonshine[2811]: 2026-07-29T11:17:26.415533Z  INFO moonshine_core::session::manager: Launching session (starting compositor and app).
Jul 29 06:17:26 nixos-desktop moonshine[2811]: 2026-07-29T11:17:26.434362Z  INFO moonshine_core::session::compositor: Selected render format: DrmFourcc(AB4H) with 8 modifier(s)
Jul 29 06:17:26 nixos-desktop moonshine[2811]: 2026-07-29T11:17:26.437395Z  INFO moonshine_core::session::compositor: Compositor started: 2560x1440 @ 120Hz
Jul 29 06:17:26 nixos-desktop moonshine[2811]: 2026-07-29T11:17:26.511882Z  INFO moonshine_core::session::application: Launching application. program="/nix/store/ygi6hgpldkvnca7b65rf2w72qjjygnfg-heroic-2.22.0/bin/heroic" args=[]
Jul 29 06:17:28 nixos-desktop moonshine[2811]: 2026-07-29T11:17:28.539325Z  INFO moonshine_core::session::application: Application launched in service moonshine-session.service
Jul 29 06:17:28 nixos-desktop moonshine[2811]: 2026-07-29T11:17:28.539372Z  INFO moonshine_core::session::manager: Session launched successfully, waiting for RTSP ANNOUNCE.
Jul 29 06:17:28 nixos-desktop moonshine[2811]: 2026-07-29T11:17:28.541635Z  INFO moonshine_core::rtsp: Audio config: Stereo channels, mask=0x3, high_quality=false, config=OpusStreamConfig { channels: Stereo, streams: 1, coupled_str>
Jul 29 06:17:28 nixos-desktop moonshine[2811]: 2026-07-29T11:17:28.541811Z  INFO moonshine_core::session::manager: Starting session streams.
Jul 29 06:17:28 nixos-desktop moonshine[2811]: 2026-07-29T11:17:28.551037Z  INFO moonshine_core::session::manager: Session streams started successfully.
Jul 29 06:17:28 nixos-desktop moonshine[2811]: 2026-07-29T11:17:28.551493Z  INFO moonshine_core::session::stream::control: Sent HDR mode (initial): enabled=true
Jul 29 06:17:28 nixos-desktop moonshine[2811]: 2026-07-29T11:17:28.737597Z  INFO moonshine_core::session::stream::control::input: Gamepad 0 connected.
Jul 29 06:17:29 nixos-desktop moonshine[2811]: 2026-07-29T11:17:29.218551Z  INFO moonshine_core::session::stream::video::pipeline: Switching encoder color description to ColorDescription { color_primaries: 1, transfer_characteristi>
Jul 29 06:17:29 nixos-desktop moonshine[2811]: 2026-07-29T11:17:29.219492Z  INFO moonshine_core::session::stream::video::pipeline: HDR mode state changed: enabled=false, metadata=none
Jul 29 06:17:29 nixos-desktop moonshine[2811]: 2026-07-29T11:17:29.228987Z  INFO moonshine_core::session::stream::control: Sent HDR mode (metadata update): enabled=false
```
If we decide to add tests, we'll have to `substituteInPlace` or patch that hardcoding.
