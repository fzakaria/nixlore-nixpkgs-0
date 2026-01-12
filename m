From: "eightballocto" <eightballocto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Mon, 12 Jan 2026 19:32:01 +0000
Message-ID: <478174.c3740166987@nixpkgs.nixlore.dev>
In-Reply-To: <478174@nixpkgs.nixlore.dev>
References: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174#issuecomment-3740166987
X-GitHub-Login: eightballocto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could add a `network-online.target` dependency to ensure-printers, but really it should work regardless of the whether the printer is available.
> 
> This seems to be only relevant for IPP printers, for which you can use the [method](https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-2200268221) I discovered. I think this should be documented.

I checked the path in your linked comment (`/var/lib/cups/ppd/`) and it doesn't seem to have the generated PPD for the IPP printer *until* I reset the service, so I'm not sure if this is a reliable workaround. The only other route I can think of is to connect a router configured for this laptop so that the need for `wpa-supplicant` is circumvented, but there's unfortunately only so many outlets to go around in this spot where I'm trying to set up this "intel celery" laptop print server.

EDIT (plus stealth edit): I saw the note where it said to manually add the printer and while that is an option for me, It's not a desirable one. It feels like it circumvents the entire concept of declarative configuration, plus I like to keep things simple and documented, even if it's just in a configuration (perhaps it's a me thing). I will try to see what workarounds I can come up with based on the info provided.
