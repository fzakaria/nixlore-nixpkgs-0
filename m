From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.9.10 -> 2.9.13
Date: Tue, 11 Aug 2026 22:12:04 +0000
Message-ID: <550156.rc3762088602@nixpkgs.nixlore.dev>
In-Reply-To: <550156.patch.20d9097277e0@nixpkgs.nixlore.dev>
References: <550156@nixpkgs.nixlore.dev> <550156.patch.20d9097277e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550156#discussion_r3762088602
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -127,15 +127,16 @@ async def eval(cls, expr: str) -> Union[List, Dict, int, float, str, bool]:
> [...]
> -            )
> +        with (
> +            urlopen(
> +                f"https://github.com/music-assistant/music-assistant/archive/refs/tags/{version}.tar.gz"
> +            ) as response,
> +            tarfile.open(fileobj=BytesIO(response.read())) as file,
> +        ):
> +            file.extractall(tmp, filter="data")

```suggestion
            tarfile.open(fileobj=BytesIO(response.read())) as tar,
        ):
            tar.extractall(tmp, filter="data")
```
