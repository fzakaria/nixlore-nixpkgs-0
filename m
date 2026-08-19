From: "wtf9880" <wtf9880@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Wed, 19 Aug 2026 07:40:30 +0000
Message-ID: <520383.c5339022819@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-5339022819
X-GitHub-Login: wtf9880
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone had this issue in Linux and Darwin here?

I have this problem is latest NixOS on unstable branch, the problem is my CPU does not support AVX and AVX2 which `bun` requires
```bash
$ nix run nixpkgs#bun
Illegal instruction        (core dumped) nix run nixpkgs#bun
```

> ETA: bun is not a runtime dependency of opencode, but if I try it, I also get a failure.

although bun is not runtime dependency but i think it opencode is bundling bun somehow so when bundled bun is not baseline version(means it does not run without AVX2) opencode will fail too
