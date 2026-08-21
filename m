From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/treewide: migrate inline includes to nav.json
Date: Fri, 21 Aug 2026 09:43:11 +0000
Message-ID: <554651.rc3829188324@nixpkgs.nixlore.dev>
In-Reply-To: <554651.patch.8c6681fb46c4@nixpkgs.nixlore.dev>
References: <554651@nixpkgs.nixlore.dev> <554651.patch.8c6681fb46c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554651#discussion_r3829188324
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/include-to-nav.py b/doc/doc-support/include-to-nav.py
> @@ -0,0 +1,204 @@
> [...]
> +    if not title.anchor:
> +        sys.exit(f"{md_in}: level-1 heading has no id")
> +    if title.anchor in group_ids:
> +        sys.exit(f"{md_in}: duplicate group id {title.anchor}")
> +    group_ids.add(title.anchor)
> +
> +    return Green({
> +        "label": title.title.replace("`", ""),

Whoops. This is lossy. Needs to be fixed
