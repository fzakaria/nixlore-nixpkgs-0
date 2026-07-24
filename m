From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 16:30:24 +0000
Message-ID: <545150.c5072042033@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5072042033
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally it doesn't block users, who don't want to use this option, from supplying their own config. Lastly, user can edit the config through the webui and not declare any config.

Well, it actually does because specifying the config without a `configFile` option by placing the file in the profile directory is kind of awkward because you need to add a `PreExec` script to the systemd service.

Also, this is NixOS, everything should be declarative :). There is a lot of precedent for having both a `settings` and `configFile` option (exhibits: [A](https://search.nixos.org/options?channel=unstable&query=tempo&type=options), [B](https://search.nixos.org/options?channel=unstable&query=services.bind.&type=options#show=option%253Aservices.bind.configFile)), even if the `settings` option should be preferred. There is no reason not to add this.

I would agree with you that we should maybe add a line in the description that the `serverConfig` should be pref
