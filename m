From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.9.10 -> 2.9.13
Date: Tue, 11 Aug 2026 22:37:34 +0000
Message-ID: <550156.rc3762236923@nixpkgs.nixlore.dev>
In-Reply-To: <550156.patch.20d9097277e0@nixpkgs.nixlore.dev>
References: <550156@nixpkgs.nixlore.dev> <550156.patch.20d9097277e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550156#discussion_r3762236923
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -278,7 +281,7 @@ async def main():
>  
>  if __name__ == "__main__":
>      run_sync(["pyright", __file__])
> -    run_sync(["ruff", "check", "--ignore=E501", __file__])
> +    run_sync(["ruff", "check", "--ignore=ASYNC210,E501,EXE005", __file__])

`E501` is unused in this script, actually, so we can drop that.
`EXE005` a false-positive that is probably worth reporting to upstream.

```suggestion
    run_sync(["ruff", "check", "--ignore=ASYNC210,EXE005", __file__])
```

For `ASYNC210` see nit somewhere above (inlining).

```suggestion
    run_sync(["ruff", "check", "--ignore=EXE005", __file__])
```
