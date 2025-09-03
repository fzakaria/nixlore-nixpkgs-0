From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scdl: Add ffmpeg as a dependency of scdl
Date: Wed, 03 Sep 2025 04:02:58 +0000
Message-ID: <439763.rc2317699840@nixpkgs.nixlore.dev>
In-Reply-To: <439763.patch.a06090e94a6a@nixpkgs.nixlore.dev>
References: <439763@nixpkgs.nixlore.dev> <439763.patch.a06090e94a6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439763#discussion_r2317699840
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix
> @@ -16,16 +17,19 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      termcolor
> +      requests
> +      tqdm
> +      pathvalidate
> +      soundcloud-v2
> +      filelock
> +    ]
> +    ++ [ ffmpeg ];

1. This will not change the semantics of `with`, the correct way to ensure that `ffmpeg` comes not from `python3Packages` is to use parens:
```nix
(with someScope; [item1 item2]) ++ [item3]
```
2. This will not bring `ffmpeg` to the **run**time path. See [yt-dlp recipe](https://github.com/NixOS/nixpkgs/blob/d7600c775f877cd87b4f5a831c28aa94137377aa/pkgs/by-name/yt/yt-dlp/package.nix#L85) on how it's achieved
