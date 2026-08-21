From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 19:49:32 +0000
Message-ID: <544393.c5374610204@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5374610204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I forgot about that port discussion. But this module does not use avahi, it merely uses the same port through an embedded Rust library, so going through `services.avahi.openFirewall` doesn't seem like the way to go? (Actually would it even work? It has no effect without `services.avahi.enable = true`, at which point you're spawning another service that would occupy the port though, so the Rust library can't do its job anymore...)

> For reference, the discovery code via the mdns_sd crate is here: [hgaiser/moonshine@main/moonshine-core/src/discovery.rs](https://github.com/hgaiser/moonshine/blob/main/moonshine-core/src/discovery.rs?rgh-link-date=2026-08-21T19%3A27%3A21Z)

The rust library publishes, the first type is just named misleading. moonshine does publishing only, so any client that wants to discover it needs avahi (or resolved but that doesn't integrate with desktop applets or most noteable pulseaudio). And yep, it would work. I have moonshine, avahi and resolved on the gaming station and probably avahi and some others on the client. On my home server add a couple of HASS services to the mix. The 5353 port is not being oocupied by a signle program, they probably set reuse or something so that everyone can listen on it and gets the packets.

So, yeah, we probably need to open that port, too :)
