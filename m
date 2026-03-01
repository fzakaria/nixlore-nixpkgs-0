From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.batinfo: 2.0 -> 0.4.2
Date: Sun, 01 Mar 2026 15:02:53 +0000
Message-ID: <495358.c3980187413@nixpkgs.nixlore.dev>
In-Reply-To: <495358@nixpkgs.nixlore.dev>
References: <495358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495358#issuecomment-3980187413
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually not that simple: `batinfo` is [used](https://github.com/NixOS/nixpkgs/blob/45d84bac541105a968ce37e73bb97a4f8c07926a/pkgs/servers/home-assistant/component-packages.nix#L3433) by the [Linux Battery integration](https://www.home-assistant.io/integrations/linux_battery/) for Home Assistant (specifically [here](https://github.com/home-assistant/core/blob/ddf7a783a8c022839248c32e0ff044f63e7407b6/homeassistant/components/linux_battery/sensor.py#L9).) That integration is marked as [legacy](https://www.home-assistant.io/docs/quality_scale/#-legacy), and also hasn't seen any meaningful activity for years... but we can't just drop both `batinfo` and `linux_battery` integration as users might still rely on the latter, so for now I suggest we merge this pull-request as is.

And yes, the upstream project really released version 2.0 _before_ version 0.4.2, I believe it's a typo and should have been version 0.2 actually:

https://github.com/user-attachments/assets/f1dd3b25-0467-40b0-8b40-6060edbe8429
