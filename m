From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 16:28:20 +0000
Message-ID: <507728.rc3112177335@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3112177335
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/update.py b/pkgs/applications/networking/instant-messengers/discord/update.py
> @@ -75,6 +85,46 @@ def prefetch(url: str) -> str:
> [...]
> +    return ".".join(str(x) for x in triple)
> +
> +
> +def fetch_distro_source(variant: Variant) -> dict:
> +    _, branch = variant
> +    manifest = fetch_distro_manifest(branch)
> +
> +    version = version_triple_to_str(manifest["full"]["host_version"])

I think this is a good use for dataclasses or pydantic models. I personally like pydantic.
