From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 11:05:45 +0000
Message-ID: <470251.rc2618962434@nixpkgs.nixlore.dev>
In-Reply-To: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2618962434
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

By passing an exception like that, it will only print the description and the type. You should use `repr` on all `try-except Exception` blocks

```py
>>> str(Exception('this is a description'))
'this is a description'
>>> repr(Exception('this is a description'))
"Exception('this is a description')"
```


```suggestion
            log.warning("Unexpected error fetching tags for %s: %s", self.uri, repr(e))
```
