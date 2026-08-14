From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Fri, 14 Aug 2026 09:54:37 +0000
Message-ID: <550245.c5291978244@nixpkgs.nixlore.dev>
In-Reply-To: <550245@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#issuecomment-5291978244
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not entirely happy with the module, but I think it should be sufficient for now in the current state.
A few pain points:
* Should openFirewall really open the remote build port as well? I"m not quite sure if we should consider the latter more sensitive. On the other hand, the remote build system seems to employ some (superficially solid looking) crypto for authentication and encryption, so I guess it should be fine.
* Unfortunately, apart from the one-way `--remote-build-only` flag, there is no way to explicitly and declaratively specify whether the remote build server should be enabled. Specifically, it's stored as a JSON bool in the `.device-builder.json` in the configuration directory, so in theory one could set that employing some JSON editing tools before starting ESPHome itself, but that feels quite messy.
* Bikeshedding around option names. For example, our HTTP host option is called `address` so I called the remote build equivalent `remoteBuildAddress` as well for consistency, even though the device builder CLI calls it `host` in both cases
* If it was a new module, we should probably use `esphome-device-builder` as a name consistently, but I don't think a rename is worth the hassle at this point

@mweinelt @oddlama If you find the time, I'd appreciate if you could take another look at the current state and tell me what you think.
