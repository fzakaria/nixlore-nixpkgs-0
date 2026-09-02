From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/treewide: migrate inline includes to nav.json
Date: Wed, 02 Sep 2026 15:25:52 +0000
Message-ID: <554651.rc3915747055@nixpkgs.nixlore.dev>
In-Reply-To: <554651.rc3829188324@nixpkgs.nixlore.dev>
References: <554651@nixpkgs.nixlore.dev> <554651.rc3829188324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554651#discussion_r3915747055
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

We can also do some fixup after the migration was done.  I think titles read better without it
