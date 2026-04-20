From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 16:27:14 +0000
Message-ID: <507728.rc3112169065@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3112169065
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/update.py b/pkgs/applications/networking/instant-messengers/discord/update.py
> @@ -13,6 +13,8 @@
>  
>  VERSION_REGEX = re.compile(r"\/([\d.]+)\/")
>  
> +DISTRO_MANIFEST_URL = "https://updates.discord.com/distributions/app/manifests/latest?channel={branch}&platform=linux&arch=x64"

nit: regular variants use `url_for_variant`. What if we add this as a second function that generates distro urls? `distro_manifest_url_for_variant`

Just for consistency really
