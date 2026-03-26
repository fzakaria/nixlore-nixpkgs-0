From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.oref_alert: 4.1.1 -> 6.14.0
Date: Thu, 26 Mar 2026 18:41:15 +0000
Message-ID: <501935.c4137355661@nixpkgs.nixlore.dev>
In-Reply-To: <501935@nixpkgs.nixlore.dev>
References: <501935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501935#issuecomment-4137355661
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried disabling the tests and enabling the integration, got this error: ` OSError: [Errno 30] Read-only file system: '/var/lib/hass/custom_components/oref_alert/cards/oref-alert-polygons.js'`

So it seems the integration attempts to modify the file [here](https://github.com/amitfin/oref_alert/blame/44a4a142d2710cb3343b742c41f9531c864ea3f2/custom_components/oref_alert/custom_cards.py#L62), but it doesn't work because it's a read-only symlink to the nix store. They disable the generation in the tests, but for real-word use case we still want the generation, but maybe make it write the file to somewhere else? or make a suggestion to upstream? I am not sure how to approach this.
