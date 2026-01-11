From: "Smephite" <Smephite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: add option to retrieve generated config file
Date: Sun, 11 Jan 2026 16:28:28 +0000
Message-ID: <465448.c3734955827@nixpkgs.nixlore.dev>
In-Reply-To: <465448@nixpkgs.nixlore.dev>
References: <465448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465448#issuecomment-3734955827
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this change overwrite any settings changed in `services.headscale.settings`?
I feel the approach in #478692 (which is a duplicate of this) seems more reasonable, setting the configPath to be null or path and overwriting it only if set (which is not by default).

I think the previous comment of changing 661 to `cfg.configFile` is what is breaking this actually. It should remain `configFile`, but I am still not convinced this is the most elegant solution.
