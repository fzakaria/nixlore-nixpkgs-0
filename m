From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxwave: 0.3.0 -> 0.4.0
Date: Wed, 22 Apr 2026 10:46:27 +0000
Message-ID: <512125.c4295541258@nixpkgs.nixlore.dev>
In-Reply-To: <512125@nixpkgs.nixlore.dev>
References: <512125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512125#issuecomment-4295541258
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for x86_64-darwin fails with
```
error: compile exe zig ReleaseFast native-native: this step declares an upper bound of 8000000000 bytes of memory, exceeding the available 7516192768 bytes of memory
info: use --maxrss 8000000000 to proceed, risking system memory exhaustion
```

I wonder if we should set `--maxrss` when building zig packages. But which value would we set it to? It depends on how much memory is available during build, but that might differ a lot, right?
