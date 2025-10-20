From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Mon, 20 Oct 2025 20:21:46 +0000
Message-ID: <452963.c3423595954@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3423595954
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for further referece, I forgot to try the `--server` functionality. When I ran it for the first time, it crashed:
```
[nix-shell:~/.cache/nixpkgs-review/pr-452963-9]$ ./results/sdrpp-x86_64-linux/bin/sdrpp --server
[20/10/2025 17:18:53.000] [INFO] SDR++ v1.2.1-unstable-2025-10-09
[20/10/2025 17:18:53.000] [INFO] Loading config
[20/10/2025 17:18:53.000] [INFO] =====| SERVER MODE |=====
[20/10/2025 17:18:53.000] [INFO] Loading modules
[20/10/2025 17:18:53.000] [WARN] Module directory /home/rafael/.cache/nixpkgs-review/pr-452963-9/@prefix@/lib/sdrpp/plugins does not exist, not loading modules from directory
Segmentation fault         (core dumped) ./results/sdrpp-x86_64-linux/bin/sdrpp --server
```

However, when I ran it again it worked, and it did not crash again. I don't know the reason, there might be an edge-case bug in your patch, but, as I mentioned, after the first time crash, it did not happen again.
