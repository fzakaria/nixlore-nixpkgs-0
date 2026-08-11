From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.9.10 -> 2.9.13
Date: Tue, 11 Aug 2026 22:29:54 +0000
Message-ID: <550156.rc3762195700@nixpkgs.nixlore.dev>
In-Reply-To: <550156.patch.20d9097277e0@nixpkgs.nixlore.dev>
References: <550156@nixpkgs.nixlore.dev> <550156.patch.20d9097277e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550156#discussion_r3762195700
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -82,15 +82,15 @@
> [...]
> -def run_sync(cmd: List[str]) -> None:
> +def run_sync(cmd: list[str]) -> None:
>      print(f"$ {' '.join(cmd)}")
> -    process = run(cmd)
> +    process = run(cmd, check=False)
>  
>      if process.returncode != 0:
>          sys.exit(1)

Alternative, Nit?:

```suggestion
    run(cmd, check=True)
```
