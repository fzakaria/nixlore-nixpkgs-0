From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: move back to a compiled build
Date: Fri, 23 Jan 2026 09:55:47 +0000
Message-ID: <479617.c3789408967@nixpkgs.nixlore.dev>
In-Reply-To: <479617@nixpkgs.nixlore.dev>
References: <479617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479617#issuecomment-3789408967
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well certainly it's a lot bigger at the bad build commit referenced above vs the last good build, and looks like it hit a 4GB limit:

```bash
# Good
❯ git rev-parse HEAD
ea30586ee015f37f38783006a9bc9e4aa64d7d61
❯ nix path-info -Sh /nix/store/ia4xp2nb3pxff7aklk19w1gjgdf220pj-opencode-node_modules-1.1.14
/nix/store/ia4xp2nb3pxff7aklk19w1gjgdf220pj-opencode-node_modules-1.1.14	 339.0 MiB

# Bad
❯ git rev-parse HEAD
bde09022887110deb780067364a0818e89258968
❯ nix path-info -Sh /nix/store/1x4cc6nq7770xchgm0bmcsajk7qyxzmz-opencode-node_modules-1.1.25
/nix/store/1x4cc6nq7770xchgm0bmcsajk7qyxzmz-opencode-node_modules-1.1.25	   4.0 GiB
```
