From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Mon, 20 Oct 2025 19:24:33 +0000
Message-ID: <452963.c3423431481@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3423431481
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there is something wrong with the patch. I tried running it through `nixpkgs-review`, it built fine for both `x86_64` and `aarch64-linux`.

However, when I tried to run the binary it errored:

```
[nix-shell:~/.cache/nixpkgs-review/pr-452963-8]$ results/sdrpp-x86_64-linux/bin/sdrpp 
[20/10/2025 16:21:40.000] [INFO] SDR++ v1.2.1-unstable-2025-10-09
[20/10/2025 16:21:40.000] [INFO] Loading config
[20/10/2025 16:21:40.000] [ERROR] Resource directory doesn't exist! Please make sure that you've configured it correctly in config.json (check readme for details)
```

You can reproduce it by running `nix run nixpkgs#nixpkgs-review -- pr --package-regex "sdrpp" 452963`. Could you take a look at this? If I find out the problem before, I'll comment.
