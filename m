From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Mon, 22 Dec 2025 21:59:27 +0000
Message-ID: <470774.c3684313762@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3684313762
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that. It still works locally.

I have now reverted and re-run, you can see the build above. It still fails, but now I can not see any reason for it in the logs.

It says 
```
2025-12-22T21:35:06.5019357Z error: Cannot build '/nix/store/qms7j1minqimmk2qnrarrvpn3iglnian-pycharm-oss-2025.3.tar.gz.drv'.
2025-12-22T21:35:06.5020621Z        Reason: 1 dependency failed.
2025-12-22T21:35:06.5021043Z        Output paths:
2025-12-22T21:35:06.5021976Z          /nix/store/1gy2khr7xvzskvgwfbkbx98b8ffv6gkx-pycharm-oss-2025.3.tar.gz
2025-12-22T21:35:06.5025390Z error: Build failed due to failed dependency
2025-12-22T21:35:06.5032143Z error: Cannot build '/nix/store/khm75bcbdp09nxswfqy8s8w5xpp1nxcg-pycharm-oss-2025.3.drv'.
2025-12-22T21:35:06.5033130Z        Reason: 1 dependency failed.
2025-12-22T21:35:06.5038145Z        Output paths:
2025-12-22T21:35:06.5040201Z          /nix/store/fvb2chmx7qwa0rqsvhr1n931lmzr7qys-pycharm-oss-2025.3
2025-12-22T21:35:06.5041002Z error: Build failed due to failed dependency
```

but at no point can I find the string "Cannot build" for any of the dependencies.

https://github.com/theCapypara/nixpkgs-review-gha/actions/runs/20444141934/job/58743790059

Edit: It's the brokenPlugins.json. Again.

```
2025-12-22T21:20:18.4212796Z error: hash mismatch in fixed-output derivation '/nix/store/kssjag44xj8089sn70jd1qnmcrilbfhq-brokenPlugins.json.drv':
2025-12-22T21:20:18.4213904Z          specified: sha256-Q46zOp5HiY7R8OV3odz5kOybKaLKhzb9rrxnUtEFNZo=
2025-12-22T21:20:18.4214568Z             got:    sha256-VJvJt39fSKw2ld1Y4AQeBIINLehNiHeLNhYLMZATnwY=
```
