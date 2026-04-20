From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 16:30:57 +0000
Message-ID: <507728.rc3112194059@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3112194059
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/update.py b/pkgs/applications/networking/instant-messengers/discord/update.py
> @@ -90,16 +140,19 @@ def main():
> [...]
> -        sri_hash = prefetch(url)
> -
> -        sources[serialize_variant(v)] = {
> -            "url": url,
> -            "version": version,
> -            "hash": sri_hash,
> -        }
> +        if v in DISTRO_VARIANTS:

Perhaps if we implement a `kind` field, we can just store the kind as part of `Variant` to avoid checking it like this.
