From: "siblingsofthevoid" <siblingsofthevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Thu, 18 Jun 2026 16:42:29 +0000
Message-ID: <478174.c4744165137@nixpkgs.nixlore.dev>
In-Reply-To: <478174@nixpkgs.nixlore.dev>
References: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174#issuecomment-4744165137
X-GitHub-Login: siblingsofthevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kinda thought that ensure printers would check if the printer is even online/reachable before trying to add it. That, at least to me, would make more sense. Particularly for network printers. My idea would be to wait for network and then ping the printer or some such thing to make sure that we don't bother adding it, if it can't even be reached. That should produce a log message to let the user know why their printer wasn't added.

This would be far better for wireless/mobile devices and, at least in my opinion, make the behavior more predictable. That way systemd doesn't degrade if you're on a laptop and not in the location where the printer is and your nixos-rebuild doesn't crap its pants (more common than I'd like...) because ensure-printers failed to start. Even though that is an expected scenario when the device cannot reach said printer.

I guess this could be solved by generating the ppd file, but not even having the printer in the UI unless you're in the same network would actually be nice.
