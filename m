From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/mautrix: unify bridge modules
Date: Sat, 28 Nov 2026 12:31:33 +0000
Message-ID: <581772.c7239287141@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#issuecomment-7239287141
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128123133.lkbQLhc1gUGimEDVbEZaTZfCxp7FaX7pZT6duOpAi50@z>

The main reason I went with `bridges.<name>` + `type` at first was `mautrix-meta`, because it has multiple modes (`facebook`, `instagram`, `messenger`, `facebook-tor`) and multiple instances, so the instance name doesn't always match the bridge type.

After looking at how `servarr` is structured, I agree there's a much cleaner way to do this. Having a `mautrix/` directory with a shared helper and keeping one separate NixOS module file per bridge (`discord.nix`, `signal.nix`, `whatsapp.nix`, `telegram.nix`, `meta.nix`) would be way cleaner
