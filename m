From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elephant: services.elephant.enable = true; doesn't launch elephant
Date: Wed, 10 Jun 2026 14:51:33 +0000
Message-ID: <530379.c4671519679@nixpkgs.nixlore.dev>
In-Reply-To: <530379@nixpkgs.nixlore.dev>
References: <530379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530379#issuecomment-4671519679
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only needs to be started manually the first time. If you logged out and back in, or rebooted, it would start. It's still declarative as there is a wantedBy in the service definition, but switch-to-configuration does not support managing user services. There are existing issues for this, but it's a global issue and not limited to this service.

Here are some other examples of user services:
- https://search.nixos.org/options?channel=26.05&query=redshift#show=option%253Aservices.redshift.enable
- https://search.nixos.org/options?channel=26.05&query=xautolock#show=option%253Aservices.xserver.xautolock.enable
- https://search.nixos.org/options?channel=26.05&query=nm-applet#show=option%253Aprograms.nm-applet.enable

And there are more than these. Grep for `systemd.user.services` in nixpkgs and you'll see. I don't see how the elephant service is out of line with any of these.
