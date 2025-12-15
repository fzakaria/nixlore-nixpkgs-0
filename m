From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 14:18:46 +0000
Message-ID: <470251.rc2619626833@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2618926674@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2618926674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2619626833
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -204,6 +263,104 @@ def latest_commit(self) -> tuple[str, datetime]:
> [...]
> +                tag_name = ref_node["name"]
> +                commit_date = self._extract_commit_date(ref_node["target"])
> +                if not commit_date:
> +                    continue
> +
> +                try:
> +                    version = parse_version(tag_name)
> +                    valid_versions.append((tag_name, version, commit_date))

The next lines exit this code branch and lose access to the `version` variable, so they cannot physically use it. Its value is stored in `valid_versions` by index 1, which is also never accessed (there is no `valid_versions[1]`)

It is easier to spot in my refactor from another comment
