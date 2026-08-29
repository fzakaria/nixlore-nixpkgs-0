From: "ArkieSoft" <ArkieSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/web-apps/websurfx.nix: error converting Lua nil to u8 (expected number or string coercible to number)
Date: Sat, 29 Aug 2026 05:39:03 +0000
Message-ID: <529636.c5460615857@nixpkgs.nixlore.dev>
In-Reply-To: <529636@nixpkgs.nixlore.dev>
References: <529636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529636#issuecomment-5460615857
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I dug around using the systemd entry, and apparently the config file is in `/nix/store/9b9v5yg06vzanpywrdhmjmcynf1parwz-config.lua:%t/websurfx/.config/websurfx/config.lua`, or `/nix/store/9b9v5yg06vzanpywrdhmjmcynf1parwz-config.lua` but that directory doesn't exist, so websurf is being told to read from a file that doesn't exist.

So I tried just using default settings, no entries in `websurfx.settings`. Same error, no dice. 

Switched to the unstable package, no dice.
