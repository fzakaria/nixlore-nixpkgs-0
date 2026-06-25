From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] librewolf-bin-unwrapped: 152.0-1 -> 152.0.2-1
Date: Thu, 25 Jun 2026 07:28:17 +0000
Message-ID: <534931.c4796883721@nixpkgs.nixlore.dev>
In-Reply-To: <534931@nixpkgs.nixlore.dev>
References: <534931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534931#issuecomment-4796883721
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was incorrect to suggest this relates directly to rebuilds. The impl here is based on `pkgs/by-name` paths: https://github.com/NixOS/nixpkgs/blob/2ca2b09ef294aae2f3935a568b9a228bfd5ac05f/ci/github-script/merge.js#L18-L27

And that is cross-referenced against a maintainer map downloaded from a recent merge-group artifact on the base branch: https://github.com/NixOS/nixpkgs/blob/2ca2b09ef294aae2f3935a568b9a228bfd5ac05f/ci/github-script/bot.js#L21-L76

---

Looking at an example `maintainers` artifact from a recent run: https://github.com/NixOS/nixpkgs/actions/runs/28128142430#artifacts

I noticed `librewolf-bin-unwrapped` is not present, but `librewolf-unwrapped` does have:
```json
[114159, 7389000, 9132420, 14074615, 22211000, 63592189, 87016780]
```

It's possible that the maintainer map itself only contains packages built by hydra (or more accurately, evaluated by CI's eval job).
