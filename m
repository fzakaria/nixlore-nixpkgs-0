From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 16:52:27 +0000
Message-ID: <507728.rc3112308945@nixpkgs.nixlore.dev>
In-Reply-To: <507728.rc3112156668@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.rc3112156668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3112308945
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/update.py b/pkgs/applications/networking/instant-messengers/discord/update.py
> @@ -75,6 +85,46 @@ def prefetch(url: str) -> str:
>      return sri_hash
>  
>  
> +def fetch_distro_manifest(branch: Branch) -> dict:
> +    url = DISTRO_MANIFEST_URL.format(branch=branch.value)
> +    headers = {"User-Agent": "Discord-Updater/1"}

> Do you think we would get blocked by them if we mention Nixpkgs? 

I doubt it, we're such a small userbase for discord (even if we imagined every single nixos users using discord) that they won't care, I remember leaving it to Discord-Updater/1 since that's what code used (IIRC), but I'll change it to nixpkgs identity if works otherwise I'll keep it as is
