From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Mar 2026 12:37:26 +0000
Message-ID: <446307.c4117916460@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4117916460
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> someone wrote a message who wanted to save have all stateful files in /var/lib as expected (for backups or so).

I'm not in favor of this, at least in this PR that you want to get merged asap, as it will bring in additional complexity and risk of breakage when upstream updates. And imo/experience there is no need for back up as everything should be defined in nix. I've deleted var and etc crowdsec dirs countless times, without any problem or loss of config. So if you want to explore that path, a separate PR seems appropriate.

We previously tried creating the initial setup procedure with tmpfiles and with a systemd service. Tmpfiles doesn't work in our use case, I'm not sure why. The service doesn't work either due to dynamic user IIRC. Maybe we could replace the activation script by a non dynamic user service (so, a 2nd setup service in addition to the existing one).

Also I didn't see any testing of each cscli subcommands in the tests you added. That would be nice to have.

Always open for discussion ofc.
