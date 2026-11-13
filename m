From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Fri, 13 Nov 2026 10:22:57 +0000
Message-ID: <587532.r5889383242@nixpkgs.nixlore.dev>
In-Reply-To: <587532@nixpkgs.nixlore.dev>
References: <587532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587532#pullrequestreview-5889383242
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux builds both packages with the new hash, so the hash itself is good (nixpkgs-review: https://github.com/NixOS/nixpkgs/pull/587532#issuecomment-6849537503). One inline note on the hash, one on quoting.

Separate, since it is outside the diff: the installPhase comment still says

```nix
# Windows executables that "bun install --os=*" fetches are never
# executed.
```

Native builds no longer pass `*`, so that block needs rewording for the cross path.
