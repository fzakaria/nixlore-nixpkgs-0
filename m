From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Sun, 19 Apr 2026 09:01:40 +0000
Message-ID: <510468.rc3106547648@nixpkgs.nixlore.dev>
In-Reply-To: <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3106547648
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -508,28 +553,11 @@ def to_sri_hash(self) -> str:
> [...]
> -            if tag and tag[0].isdigit():
> -                tag_part = tag
> -
> -        return f"{tag_part}-unstable-{date_str}"
> -
>      @staticmethod
> -    def parse_version_string(version_str: str) -> tuple[datetime, str | None]:
> +    def parse_version_string(version_str: str) -> tuple[datetime | None, str | None]:

This cannot return `datetime | None`, only the second return value is nullable
