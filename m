From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 16:29:52 +0000
Message-ID: <507728.rc3112187045@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3112187045
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/update.py b/pkgs/applications/networking/instant-messengers/discord/update.py
> @@ -75,6 +85,46 @@ def prefetch(url: str) -> str:
> [...]
> +    return {
> +        "version": version,
> +        "distro": {
> +            "url": distro_url,
> +            "hash": distro_hash,
> +        },
> +        "modules": modules,
> +    }

To make parsing easier for future format changes, I think we should add some kind of `format` or `kind` field now to make it forwards-compatible.

I suggest `distro` and `legacy`
