From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 17:20:01 +0000
Message-ID: <470251.rc2616424060@nixpkgs.nixlore.dev>
In-Reply-To: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2616424060
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -125,6 +130,42 @@ def latest_commit(self) -> tuple[str, datetime]:
> [...]
> +                    return tag_name
> +
> +            return None
> +        except subprocess.CalledProcessError as e:
> +            log.debug("Failed to fetch tags for %s: %s", self.uri, e)
> +            return None
> +        except KeyboardInterrupt:
> +            raise

`except Exception` does not catch `KeyboardInterrupt` because the latter inherits from `BaseException`. That class is reserved for system errors, like OOM or signals to stop


```suggestion
```

(Also applies to the other usages of `except KeyboardInterrupt`)
