From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mlx-lm: 0.31.2 -> 0.31.3
Date: Wed, 22 Apr 2026 20:02:53 +0000
Message-ID: <512355.r4157586025@nixpkgs.nixlore.dev>
In-Reply-To: <512355@nixpkgs.nixlore.dev>
References: <512355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512355#pullrequestreview-4157586025
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build:

```
AttributeError: module 'mlx.core' has no attribute 'new_thread_local_stream'
```

Looks like we need mlx 0.31.2. See the [upstream changelog](https://github.com/ml-explore/mlx-lm/releases/tag/v0.31.3):

> - Thread local generation stream to accompany MLX v0.31.2

And a [relevant part of the upstream diff](https://github.com/ml-explore/mlx-lm/compare/v0.31.2...v0.31.3#diff-60f61ab7a8d1910d86d9fda2261620314edcae5894d5aaa236b821c7256badd7R13):

```diff
-MIN_MLX_VERSION = "0.30.4"
+MIN_MLX_VERSION = "0.31.2"
```
