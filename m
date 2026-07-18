From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Sat, 18 Jul 2026 21:49:53 +0000
Message-ID: <541149.c5013056765@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#issuecomment-5013056765
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Everything looks good. Follows commit conventions. The logic looks good for the service and I like the refactored systemd exec cmd. Successfully ran the new test for a sanity check. I like it, no complaints from me.

Thanks! I tried to read all the contributing guidelines and find some other modules/packages to get a feel for how this kind of thing is done.

The one thing I'm not that happy about is that if you do `sudo systemctl status syncthing-relay.service`, the `token` value will show up in plain text. I tried to look up this kind of case in the Systemd documentation, Googling, and even asking on the NixOS Matrix but no luck finding a way around it.

https://github.com/user-attachments/assets/8aa89e8d-db3a-4fbc-bad1-cc4e051fe977

I guess the proper way would be to contribute to Syncthing so it can read the value off a file, or at the very least off an environment variable. But this token value seems to be in a weird spot, since there's also no way to handle it like a secret on the Syncthing clients. For a client to use it, you have to add an URI like `relay://host:port/?id=long-id&token=plain-text-token` to `services.syncthing.settings.options.listenAddresses`, and the full URI with the plain text token will show up in the GUI and API.

So it seems to me the private relay/token implementation was an afterthought, and making this value into a proper secret all across the board would require both Syncthing changes, as well as more NixOS modules changes. Which I feel is way out of my league :sweat_smile:
