From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 14:31:51 +0000
Message-ID: <470251.rc2619683825@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2618962434@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2618962434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2619683825
X-GitHub-Login: PerchunPak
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

It is a good practice. The try-except on Exception can catch all exceptions, and most of the stdlib exceptions don't have a good description (like KeyError). I am not talking about `except subprocess.CalledProcessError` (which is slightly above), there it doesn't really make any sense to use repr.

Anyway, as the primary user of that script, this is your decision. It just saved me enough hours of rerunning scripts, but with the debugger enabled, and not only logs. Feel free to mark this as resolved if you don't want to add that.
