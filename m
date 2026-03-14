From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sat, 14 Mar 2026 21:25:16 +0000
Message-ID: <499915.rc2935847739@nixpkgs.nixlore.dev>
In-Reply-To: <499915.patch.b394e00b2395@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev> <499915.patch.b394e00b2395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#discussion_r2935847739
X-GitHub-Login: copilot-pull-request-reviewer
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

`_bootstrap_version_from_archive()` can raise `KeyError` if `SteamMacBootstrapper.version` is missing from the zip (or the path changes). That exception is not caught in the top-level handler, so the script would exit with a stack trace instead of a controlled `error:` message. Consider catching `KeyError` (either inside `_bootstrap_version_from_archive` and re-raising `UpdateError`, or adding it to the exception tuple in `__main__`).
