From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat: refactor and switch to deb source; support wayland
Date: Wed, 07 Oct 2026 12:34:05 +0000
Message-ID: <560225.rc4206918197@nixpkgs.nixlore.dev>
In-Reply-To: <560225.patch.db2feb60770c@nixpkgs.nixlore.dev>
References: <560225@nixpkgs.nixlore.dev> <560225.patch.db2feb60770c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560225#discussion_r4206918197
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/update.py b/pkgs/by-name/we/wechat/update.py
> @@ -0,0 +1,424 @@
> [...]
> +    elif clean.startswith("http://"):
> +        clean = "https://" + clean[len("http://") :]
> +    return re.sub(r"/web/(\d{14})(?:[a-z]{2}_)?/", r"/web/\1id_/", clean)
> +
> +
> +def save_to_wayback(url: str) -> str:
> +    log(f"Archiving to Wayback Machine: {url}")
> +    save_api = waybackpy.WaybackMachineSaveAPI(url, USER_AGENT, max_tries=3)

This is nice, I've always want to use it for updating wechat.
