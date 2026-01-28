From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: speech-tools: Does not compile with gcc 15
Date: Wed, 28 Jan 2026 10:06:19 +0000
Message-ID: <484513.c3810284600@nixpkgs.nixlore.dev>
In-Reply-To: <484513@nixpkgs.nixlore.dev>
References: <484513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484513#issuecomment-3810284600
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is C23. 
I got the code to compile by setting `-std=gnu17`.
```nix
  env.NIX_CFLAGS_COMPILE = toString [
    "-fcommon"
    "-std=gnu17"
  ];
```
