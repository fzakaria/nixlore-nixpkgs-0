From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.1 -> 2.12.2
Date: Mon, 09 Nov 2026 08:36:49 +0000
Message-ID: <578946.c6735733731@nixpkgs.nixlore.dev>
In-Reply-To: <578946@nixpkgs.nixlore.dev>
References: <578946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578946#issuecomment-6735733731
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't experienced the hash mismatch issues since #508784 :thinking:

@rhoriguchi's `fetchzip` works fine for me:
```
❯ nix-build -E 'with import <nixpkgs> {}; fetchzip { url = "https://web.archive.org/web/20261109003701if_/https://app.netdata.cloud/agent.tar.gz"; hash = "sha256-hA2ynyctynIJXyZFlcTtbm2sIVnMc87x+UMomMX0MvE="; }'
this derivation will be built:
  /nix/store/jmnzblyi6z6z77a05i8yzc58sqp4lvgh-source.drv
building '/nix/store/jmnzblyi6z6z77a05i8yzc58sqp4lvgh-source.drv'...
structuredAttrs is enabled

trying https://web.archive.org/web/20261109003701if_/https://app.netdata.cloud/agent.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0           00:01              0
  0      0   0      0   0      0      0      0           00:02              0
  0      0   0      0   0      0      0      0           00:03              0
  0      0   0      0   0      0      0      0           00:04              0
  0      0   0      0   0      0      0      0           00:05              0
100 877.1k   0 877.1k   0      0 135.2k      0           00:06         171.8k
100  2.70M   0  2.70M   0      0 369.0k      0           00:07         540.9k
100  4.46M   0  4.46M   0      0 537.9k      0           00:08         893.3k
100  6.30M   0  6.30M   0      0 679.3k      0           00:09          1.23M
100  8.10M   0  8.10M   0      0 789.7k      0           00:10          1.58M
100  9.90M   0  9.90M   0      0 880.9k      0           00:11          1.79M
100 11.76M   0 11.76M   0      0 962.6k      0           00:12          1.80M
100 13.66M   0 13.66M   0      0  1.01M      0           00:13          1.83M
100 15.48M   0 15.48M   0      0  1.06M      0           00:14          1.82M
100 17.13M   0 17.13M   0      0  1.10M      0           00:15          1.79M
100 17.22M   0 17.22M   0      0  1.10M      0           00:15          1.79M
100 17.22M   0 17.22M   0      0  1.10M      0           00:15          1.79M
100 17.22M   0 17.22M   0      0  1.10M      0           00:15          1.79M
unpacking source archive /build/agent.tar.gz
/nix/store/rx22m67vqxqfhvzz6llsd3ink1r4qbw8-source

````
