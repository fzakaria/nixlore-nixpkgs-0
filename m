From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/matrix-authentication-service: fix extra config file loading
Date: Fri, 03 Jul 2026 21:18:37 +0000
Message-ID: <537261.c4879381387@nixpkgs.nixlore.dev>
In-Reply-To: <537261@nixpkgs.nixlore.dev>
References: <537261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537261#issuecomment-4879381387
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we're aligned already, just for clarification on your responses to my earlier statements:

> I don't really understand this first point because the current patch is also limited to LoadCredential

There's a difference though: with the current approach you can just set `client_secret_file` and modify `serviceConfig` oif matrix-authentication-service for a special use-case. With the _file-approach you can't use this module at all.

Well, except if you implement an on/off-switch, but as mentioned before, I don't think having multiple secret implementations is worth it.

> I was thinking of replacing the current implementation by the one i described, not multiple ways of doing the same thing

Well my point is, if you have an on/off switch for magic behavior, you essentially create two behaviors on how to manage secrets.

And the workaround apparently also needs __at least__ some documentation. Like, one could argue that no patch at all is needed because you can extend `systemd.services.matrix-authentication-service.serviceConfig.LoadCredential`, yet we've had the discussion in https://github.com/NixOS/nixpkgs/issues/537365.
