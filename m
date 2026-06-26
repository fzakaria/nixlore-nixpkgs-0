From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_8: 8.1.1 -> 8.1.2
Date: Fri, 26 Jun 2026 09:33:35 +0000
Message-ID: <534374.c4808311629@nixpkgs.nixlore.dev>
In-Reply-To: <534374@nixpkgs.nixlore.dev>
References: <534374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534374#issuecomment-4808311629
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC, files outside of by-name need to be owned by [`ci/OWNERS`](https://github.com/NixOS/nixpkgs/blob/master/ci/OWNERS), because we cannot assume a file->package relationship outside of by-name. But I could be misremembering something or missing some detail.

That can't be it, as https://github.com/NixOS/nixpkgs/pull/535552 pinged the maintainers correctly. Sorry for responding in haste earlier!

This PR did affect 15000 packages, so maybe it just ran into the "too many maintainers" case: https://github.com/NixOS/nixpkgs/blob/0bfa3a193f65c2e114f3d391b5c83fac005ccbb5/ci/github-script/reviewers.js#L33-L43

I'm still confused why the [comparison artifact](https://github.com/NixOS/nixpkgs/actions/runs/27983821124?pr=534374#artifacts) shows `maintainers.json` as `{}`, despite `changed-paths.json` listing the affected packages. That's implemented here: https://github.com/NixOS/nixpkgs/blob/007fdaf78d8a29514c6127c391111724b9e8f6de/ci/eval/compare/maintainers.nix#L146-L153
