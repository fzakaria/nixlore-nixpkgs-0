From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Wed, 18 Mar 2026 16:31:47 +0000
Message-ID: <499454.rc2954734276@nixpkgs.nixlore.dev>
In-Reply-To: <499454.rc2954708845@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev> <499454.rc2954708845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#discussion_r2954734276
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

I'm not sure what you mean. `asyncio.get_running_loop()` used to create a new loo if none existed, but that was deprecated on 3.10 and dropped in 3.14, hence the patch.
