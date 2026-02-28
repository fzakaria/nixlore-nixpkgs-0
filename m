From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmstate: 2.2.57 -> 2.2.60
Date: Sat, 28 Feb 2026 22:23:34 +0000
Message-ID: <493123.rc2867967418@nixpkgs.nixlore.dev>
In-Reply-To: <493123.patch.b063eb7a9426@nixpkgs.nixlore.dev>
References: <493123@nixpkgs.nixlore.dev> <493123.patch.b063eb7a9426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493123#discussion_r2867967418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmstate/update.py b/pkgs/by-name/nm/nmstate/update.py
> @@ -0,0 +1,77 @@
> [...]
> +def last_version():
> +    tag_name = fetch_json('https://api.github.com/repos/nmstate/nmstate/releases/latest')['tag_name']
> +    assert tag_name.startswith('v')
> +    return tag_name[1:]
> +
> +
> +def github_release(version: str):
> +    return fetch_json(f'https://api.github.com/repos/nmstate/nmstate/releases/tags/v{version}')

Those should take a GITHUB_TOKEN optionally
