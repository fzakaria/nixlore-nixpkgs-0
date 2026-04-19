From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Sun, 19 Apr 2026 08:59:42 +0000
Message-ID: <510468.rc3106545663@nixpkgs.nixlore.dev>
In-Reply-To: <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.patch.8f9d7e5e8bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3106545663
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -326,72 +391,46 @@ def get_latest_tag(self) -> str | None:
> [...]
> -                    if (max_invalid_date or datetime.min)
> -                    > (max_valid_date or datetime.min)
> -                    else max_valid_tag
> +        except urllib.error.HTTPError as e:
> +            if e.code in (401, 403):
> +                type(self).graphql_available = False
> +                log.warning(
> +                    "GitHub GraphQL auth failed for %s/%s (%s), using tag feed fallback for remaining repos",

This should be a hard error, an expired GitHub token for someone who runs a huge update is a big problem
