From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Tue, 29 Sep 2026 21:34:23 +0000
Message-ID: <471466.c5899401689@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-5899401689
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, those are design decision that our nginx maintainers should make IMO.

We can either go with `worker_processes 1` (the default) or `worker_processes auto` (which will scale up to physical cores iirc). I suppose many setups don't require the scale, but `auto` would be a good default for production applications. I'm leaning towards `worker_processes auto`, but I'm not sure if we can integrate that well into the current config style.

Without any `default_server` a random vhost will be treated as the default, which may or may not be desirable. Again, a professional production setup will want a clean `default_server`, while it likely doesn't matter for many personal setups.
