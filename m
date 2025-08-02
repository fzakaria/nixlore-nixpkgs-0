From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve{,studio}: 20.0 -> 20.0.1
Date: Sat, 02 Aug 2025 03:19:54 +0000
Message-ID: <427309.c3146170783@nixpkgs.nixlore.dev>
In-Reply-To: <427309@nixpkgs.nixlore.dev>
References: <427309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427309#issuecomment-3146170783
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok, I did find a smoking gun in the logs finally. I must have scrolled right past it 3 or 4 times :p

```
davinci-resolve-studio> Running phase: installPhase
davinci-resolve-studio> 
davinci-resolve-studio> ** (process:46): ERROR **: 02:46:48.408: main: mount(0, "/", 0, MS_SLAVE | MS_REC, 0): Permission denied
davinci-resolve-studio> /nix/store/nbrif411qgsj1h5r7rlgxxm140aj58dz-stdenv-linux/setup: line 1775:    44 Trace/breakpoint trap      (core dumped) appimage-run DaVinci_Resolve_Studio_20.0.1_Linux.run -i -y -n -C $out
error: Cannot build '/nix/store/b9kh45hy9fm0xqs8k9h3wmhs97gllz7f-davinci-resolve-studio-20.0.1.drv'.
```

mount() is failing in CI but not locally.
