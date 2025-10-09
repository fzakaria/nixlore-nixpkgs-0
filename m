From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Thu, 09 Oct 2025 17:15:49 +0000
Message-ID: <440513.rc2417433958@nixpkgs.nixlore.dev>
In-Reply-To: <440513.rc2404262906@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.rc2404262906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2417433958
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/default.nix b/nixos/modules/services/web-servers/gunicorn/default.nix
> @@ -0,0 +1,121 @@
> +{

> I really think this should be it's own PR... It sucks a bit to split it when one PR depends on the other, meaning one kinda have to wait for the other. But I think it would be good to have some more eyes on gunicorn in particular, because it will be used by other modules around in nixpkgs.

I prefer keeping both in the same PR:
- to avoid rebase chains across PRs, and
- so that the otterwiki module serves as an usage example of the gunicorn module.

I think it's fine to have reviews for the gunicorn modules be posted in the current PR.

> In the meanwhile, maybe it would be possible to have uwsgi host otterwiki instead if you don't want to wait? There's already a reasonably fleshed out module for uwsgi, and I think it has everything you need.

I'm fine with waiting.

The uwsgi module also has a different isolation model (not using distinct systemd dynamc users and isolated service data directories).
