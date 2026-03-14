From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 21:30:57 +0000
Message-ID: <499915.rc2935853251@nixpkgs.nixlore.dev>
In-Reply-To: <499915.rc2935847739@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev> <499915.rc2935847739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#discussion_r2935853251
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-unwrapped/update-darwin.py b/pkgs/by-name/st/steam-unwrapped/update-darwin.py
> @@ -0,0 +1,278 @@
> [...]
> +def _fetch_text(url: str) -> str:
> +    return _fetch_bytes(url).decode("utf-8")
> +
> +
> +def _bootstrap_version_from_archive(archive_bytes: bytes) -> str:
> +    with zipfile.ZipFile(io.BytesIO(archive_bytes)) as archive:
> +        return archive.read(VERSION_FILE).decode("utf-8").strip()
> +

I updated `_bootstrap_version_from_archive()` to catch a missing `SteamMacBootstrapper.version` entry and re-raise it as `UpdateError`, so the script now exits through the normal `error:` handler instead of surfacing a traceback if Valve changes the archive layout.
