From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimserver: allow only ipv4
Date: Tue, 02 Dec 2025 13:50:53 +0000
Message-ID: <465619.c3602183761@nixpkgs.nixlore.dev>
In-Reply-To: <465619@nixpkgs.nixlore.dev>
References: <465619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465619#issuecomment-3602183761
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note you can also add this to your own config today. It doesn’t have to be in the nixos module for you to apply it.

yeah, I'm aware, just assumed that if the slimserver doesn't support IPv6 at all then it would be a good idea to put the fix into nixpkgs so that it works everywhere by default

> Are you routing squeezeboxes and the UI to your server over IPv6, using AAAA records or something?

To access the UI I've been trying to use `<hostname>.lan:9000` which does AAAA. Pretty sure squeezeboxes themselves don't support IPv6.
I also didn't set the server IP/hostname explicitly on squeezebox, it just gets discovered automatically.
Now that I think about it, maybe IPv6 presence didn't actually break slimserver and maybe it were just random connection issues on squeezebox side happening at the same time? Apparently wifi on those sucks sometimes. Will try to reprod it again later.

> Is there an upstream issue for this?

If you copypaste a fragment of my logs to google then you'll find few threads including one closed issue

- https://forums.lyrion.org/forum/user-forums/linux-unix/98118-announce-squeeze-on-arch-developer-version?p=1390848#post1390848
- ~~someone here posted a different fix which seems interesting but not sure if that's correct since I don't know perl https://aur.archlinux.org/packages/logitechmediaserver?comments=all&O=70#comment-696360~~ nvm, one comment later they said that it breaks something else
- https://github.com/LMS-Community/slimserver/issues/302
