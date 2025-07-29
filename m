From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 15:40:57 +0000
Message-ID: <429273.c3133080632@nixpkgs.nixlore.dev>
In-Reply-To: <429273@nixpkgs.nixlore.dev>
References: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273#issuecomment-3133080632
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have identified the root cause of the issue. About four days ago, the file `packages/opencode/src/cli/cmd/github.ts` was added, which uses `@octokit/rest`. However, `@octokit/rest` was not added to `packages/opencode/package.json`. Instead, it is only listed in `packages/function/package.json`, which allows the project to build successfully when node_modules are installed without the `--filter=opencode` flag. I will open an upstream issue to address this.
