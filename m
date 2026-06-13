From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Sat, 13 Jun 2026 17:50:03 +0000
Message-ID: <529449.c4699310832@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4699310832
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But still, it is a bit problematic to use PATCH as that will allow all the settings that are not declared in Nix to be set to a value which is not the default, and that value will persist after startups... I'm not totally against this change
> 
> I am against this change. I want to be able to reprovision my machines from scratch and end up in the same state. This changes makes me less able to be sure about this. I'd prefer this change be hidden behind a `mutableSettings` option (akin to our `users.mutableUsers` setting).

I pretty much agree with you, but we don't have a choice, unless we are willing to maintain a full Nix mirroring of all upstream's settings in the language of NixOS modules options etc. We also can't demand users to set all settings to a value even if they just want to modify a single setting.
