From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-plugin-update: only use branch-merged tags
Date: Fri, 17 Apr 2026 17:32:43 +0000
Message-ID: <510948.rc3102140953@nixpkgs.nixlore.dev>
In-Reply-To: <510948.patch.cbc805a02df6@nixpkgs.nixlore.dev>
References: <510948@nixpkgs.nixlore.dev> <510948.patch.cbc805a02df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510948#discussion_r3102140953
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -543,6 +422,46 @@ def as_json(self) -> dict[str, str]:
> [...]
> +
> +
> +def select_latest_release_tag(tags: list[str]) -> str | None:
> +    release_tags = []
> +    for tag in tags:
> +        normalized = normalize_release_version(tag)
> +        if normalized is None:
> +            continue

BTW this removes all non-semver tags like `stable`. Perhaps there is a field in API with the tag's creation date, not just its name?
