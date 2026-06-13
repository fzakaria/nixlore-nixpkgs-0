From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 22:40:10 +0000
Message-ID: <523179.rc3408708397@nixpkgs.nixlore.dev>
In-Reply-To: <523179@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408708397
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -50,13 +65,18 @@
> [...]
>  }
>  
>  
>  EXTRA_DEPS = {
> +    # Those providers cannot guard pydantic behind TYPE_CHECKING
> +    "msx_bridge": ["pydantic"],
> +    "nicovideo": ["pydantic"],
> +    "sendspin": ["aiosendspin.optional-dependencies.server"],

That makes no sense, if you're handling optionals now.

>   "requirements": ["aiosendspin[server]==6.0.5", "av==16.1.0"],
