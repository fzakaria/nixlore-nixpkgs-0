From: "cascornelissen" <cascornelissen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Wed, 20 May 2026 21:58:54 +0000
Message-ID: <520383.c4502983182@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4502983182
X-GitHub-Login: cascornelissen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a Nix Bun issue, I can reproduce the segfault without Opencode like so:

```shell
echo 'console.log("hi", Bun.version)' > /tmp/nix-520383.ts && \
bun build --compile /tmp/nix-520383.ts --outfile /tmp/nix-520383 && \
/tmp/nix-520383
```

Note that `bun` here comes from (unstable) nixpkgs too. Running the same `bun build --compile` with the v1.3.13 binary downloaded from oven-sh/bun releases, on the same system does produce an executable that runs fine,  only the nixpkgs-built bun produces broken `--compile` output. 🤯
