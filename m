From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Tue, 02 Jun 2026 11:59:08 +0000
Message-ID: <526488.c4602159241@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4602159241
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say the service should take responsibility for getting ownership and permissions correct on files it writes and therefore "owns" (just imperative.conf, no? maybe the directory itself so it can create imperative.conf?)), and should leave other files alone -- complaining if it can't read them, but not taking any corrective action. I think this is overall less surprising behaviour.

> The `extraConfigFiles` instead are meant be extra files that the daemon will load but never touch, so ideally they belong to somewhere in you NixOS configuration, not in /etc/wpa_supplicant.

FWIW I would have thought `/etc/wpa_supplicant` is exactly where I'd put files that the daemon would load but never touch. In my mind, programs read config from `/etc` and write state to `/var` or `/run` or whatever. I know this isn't universal, but I find "there's a directory `/etc/wpa_supplicant`, but you can't put your `wpa_supplicant.conf` in there" pretty counterintuitive. Likewise, when the manual says that keys or certificates or other things should be in there, which the daemon certainly shouldn't be writing, then:

- it's a little surprising to insist that these files must be *owned* by the user, instead of just readable by it,
- it's a little surprising if my static hand-crafted config files don't fall in the same bucket.
