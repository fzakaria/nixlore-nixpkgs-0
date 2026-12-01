From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/continuwuity: remove user & group options
Date: Tue, 01 Dec 2026 23:21:28 +0000
Message-ID: <591420.c7329245817@nixpkgs.nixlore.dev>
In-Reply-To: <591420@nixpkgs.nixlore.dev>
References: <591420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591420#issuecomment-7329245817
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nowadays, it uses id-mapped mounts if possible, completely removing the need to chown.

Seems like it has changed since last time I checked, but indeed that is mentioned in the man page. Thanks for letting me know, I guess this is fine then, I stand corrected :)

However, I personally use the group option to set the group to `nginx`, since I am listening on a unix socket, which I think is quite useful. It's not the end of the world to get rid of it since I can always set it directly on the systemd service tho. I'll defer the decision to the maintainers of this package tho (some of which I'll ping now since they are not maintainers of the module: @bartoostveen @thetayloredman @pyrox0)

Edit: I'd be fine with removing the `group` option when systemd socket activation (https://forgejo.ellis.link/continuwuation/continuwuity/issues/2087) is implemented
