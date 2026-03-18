From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Wed, 18 Mar 2026 17:51:24 +0000
Message-ID: <499454.rc2955218415@nixpkgs.nixlore.dev>
In-Reply-To: <499454.rc2954708845@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev> <499454.rc2954708845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#discussion_r2955218415
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/threat9-test-bed/asyncio-loop.patch b/pkgs/development/python-modules/threat9-test-bed/asyncio-loop.patch
> @@ -0,0 +1,18 @@
> [...]
> +     def __init__(self, host: str, port: int, protocol):
> +-        self.loop = asyncio.get_event_loop()
> +-
> ++        try:
> ++            self.loop = asyncio.get_running_loop()
> ++        except RuntimeError:
> ++            self.loop = asyncio.new_event_loop()
> ++            asyncio.set_event_loop(self.loop)

A note: this is really old code, basically defunct, except that `routersploit` uses it. I'm matching the upstream style to get this merged without too much difficulty.
