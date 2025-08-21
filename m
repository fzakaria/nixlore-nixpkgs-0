From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: support GitHub repositories with tag releases only
Date: Thu, 21 Aug 2025 22:50:36 +0000
Message-ID: <435695.rc2292289235@nixpkgs.nixlore.dev>
In-Reply-To: <435695.patch.3b64826e42b8@nixpkgs.nixlore.dev>
References: <435695@nixpkgs.nixlore.dev> <435695.patch.3b64826e42b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435695#discussion_r2292289235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/update-python-libraries/update-python-libraries.py b/pkgs/by-name/up/update-python-libraries/update-python-libraries.py
> @@ -457,6 +461,7 @@ def _update_package(path, target):
>              successful_fetch = True
>              break
>          except ValueError:
> +            logging.exception("Failed to fetch")

```suggestion
            logging.exception(f"Failed to fetch releases for {pname}")
```
