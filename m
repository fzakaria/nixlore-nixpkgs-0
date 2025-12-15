From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 14:25:11 +0000
Message-ID: <470251.rc2619653015@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2618962434@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2618962434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2619653015
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -125,6 +131,59 @@ def latest_commit(self) -> tuple[str, datetime]:
> [...]
> +
> +            log.debug("Found latest tag: %s", latest_tag)
> +            return latest_tag
> +        except subprocess.CalledProcessError as e:
> +            log.debug("Failed to fetch tags for %s: %s", self.uri, e)
> +            return None
> +        except Exception as e:
> +            log.warning("Unexpected error fetching tags for %s: %s", self.uri, e)

Yes, I understood that from the suggestion. I'm saying, I don't understand the benefit in a log message where I only cared about seeing the reason returned from the description. Is this just a python standard?
