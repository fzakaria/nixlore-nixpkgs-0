From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 21 Aug 2026 19:17:15 +0000
Message-ID: <544393.c5374217544@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5374217544
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding port 5353 from above: that is opened by avahi with the [services](https://search.nixos.org/options?channel=unstable&query=services).[avahi](https://search.nixos.org/options?channel=unstable&query=services.avahi).[openFirewall](https://search.nixos.org/options?channel=unstable&query=services.avahi.openFirewall) option.

Oh, I forgot about that port discussion. But this module does not use avahi, it merely uses the same port through an embedded Rust library, so going through `services.avahi.openFirewall` doesn't seem like the way to go? (Actually would it even work? It has no effect without `services.avahi.enable = true`, at which point you're spawning another service that would occupy the port though, so the Rust library can't do its job anymore...)
