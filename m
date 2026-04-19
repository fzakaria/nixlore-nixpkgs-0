From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Sun, 19 Apr 2026 08:58:09 +0000
Message-ID: <510468.rc3106544071@nixpkgs.nixlore.dev>
In-Reply-To: <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3106544071
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -326,72 +391,46 @@ def get_latest_tag(self) -> str | None:
> [...]
>  
>              if "errors" in data:
> +                if any(
> +                    error.get("code") == "graphql_rate_limit"
> +                    or error.get("type") == "RATE_LIMIT"
> +                    for error in data["errors"]
> +                ):
> +                    type(self).graphql_available = False

This is not thread-safe
https://stackoverflow.com/a/1073230/22235705
