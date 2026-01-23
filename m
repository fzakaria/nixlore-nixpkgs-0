From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: move back to a compiled build
Date: Fri, 23 Jan 2026 10:03:38 +0000
Message-ID: <479617.c3789455432@nixpkgs.nixlore.dev>
In-Reply-To: <479617@nixpkgs.nixlore.dev>
References: <479617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479617#issuecomment-3789455432
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well certainly it's a lot bigger at the bad build commit referenced above vs the last good build, and looks like it hit a 4GB limit:

Looks like it's largely in the `.bun` directory, I'm not sure that's needed?

```bash
# Good
❯ du -hcs /nix/store/ia4xp2nb3pxff7aklk19w1gjgdf220pj-opencode-node_modules-1.1.14/node_modules/.bun
411M	/nix/store/ia4xp2nb3pxff7aklk19w1gjgdf220pj-opencode-node_modules-1.1.14/node_modules/.bun
411M	total

# Bad
❯ du -hcs /nix/store/1x4cc6nq7770xchgm0bmcsajk7qyxzmz-opencode-node_modules-1.1.25/node_modules/.bun
4.4G	/nix/store/1x4cc6nq7770xchgm0bmcsajk7qyxzmz-opencode-node_modules-1.1.25/node_modules/.bun
4.4G	total
```

I'll try removing it
