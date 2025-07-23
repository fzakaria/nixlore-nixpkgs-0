From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Wed, 23 Jul 2025 12:08:41 +0000
Message-ID: <427724.c3107645533@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3107645533
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First run, baseline only Nix 2.29:

| Eval  | # 1 | # 2 | # 3 | # 4 | # 5 | # 6 | # 7 |
|-------|----------|----------|----------|----------|----------|----------|----------|
| 2000  | 4:17     | 4:29     | 4:12     | 4:15     | 4:14     | 4:20     | 4:37     |
| 4000  | 4:01     | 4:14     | 4:00     | 4:33     | 4:05     | 4:13     | 4:18     |
| 6000  | 4:03     | 3:59     | 3:54     | 3:53     | 4:22     | 3:59     | 3:51     |
| 8000  | 3:59     | 3:57     | 3:52     | 3:48     | 4:01     | 3:45     | 3:49     |
| 10000 | 3:45     | 3:53     | 3:57     | 3:49     | 3:51     | 3:45     | 3:41     |
| 12000 | 3:43     | 3:47     | 3:58     | 4:00     | 4:03     | 4:09     | 3:50     |
| 14000 | 7:42     | 7:33     | 13:19    | 9:00     | 12:59    | 6:58     | 8:36     |
| 16000 | 4:50     | 5:25     | 6:58     | 5:41     | 8:07     | 5:30     | 4:38     |
| 18000 | 5:26     | 5:37     | 6:09     | 5:15     | 6:17     | 5:17     | 5:13     |
| 20000 | 7:54     | 9:07     | 9:17     | 6:55     | :x:      | 7:31     | 8:47     |

Take aways:
- chunkSize >= 14k starts swapping significantly and is **bad**!
- chunkSize < 6k becomes a bit slower.
- chunkSize = 10k seems to be the optimum right now.
- ~~There seems to be no gain from the reported [lower memory consumption](https://discourse.nixos.org/t/nix-2-30-0-released/66449) in Nix 2.30.~~
- ~~No major regression for Nix 2.28 / 2.29 like observed in #427434.~~
- ~~No significant difference between different versions in general.~~
