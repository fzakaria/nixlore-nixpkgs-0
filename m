From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Thu, 18 Dec 2025 12:21:37 +0000
Message-ID: <471327.rc2630846873@nixpkgs.nixlore.dev>
In-Reply-To: <471327.rc2627497615@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev> <471327.rc2627497615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#discussion_r2630846873
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
> @@ -29,6 +29,24 @@
>      "hash": "sha256-WnXjX2pGroKn+KukCgPeUUZAkz2S6CdMrCc9P2VcBDQ=",
>      "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack.annotations/2.5.198/messagepack.annotations.2.5.198.nupkg"
>    },
> +  {
> +    "pname": "Microsoft.AspNetCore.App.Runtime.linux-arm64",

OK, see the latest changes, this was the important change:
```
    # keeps unnecessary platform-specific packages out of deps.json
    "-p:EnableAppHostPackDownload=false"
    "-p:EnableRuntimePackDownload=false"
```
