From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups: Adopt package and modernize --replace usage
Date: Tue, 09 Jun 2026 15:43:44 +0000
Message-ID: <529745.r4460227736@nixpkgs.nixlore.dev>
In-Reply-To: <529745@nixpkgs.nixlore.dev>
References: <529745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529745#pullrequestreview-4460227736
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for adopting `cups`!

Looks good to me.  Particularly, the `--replace-quiet` in the for loop seems justified.

I tested a bit, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/529745/commits/ceb2edc075b534083c8ed7fe2c534fcbfb2d233f) onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/a799d3e3886da994fa307f817a6bc705ae538eeb): printing works: cups calls printer filters and backends as expected. (I didn't print on real printer hardware, but verified that backends are invoked and data is delivered to them.)

[*Commit conventions* ask to "Create one commit for each logical unit"](https://github.com/NixOS/nixpkgs/blob/a799d3e3886da994fa307f817a6bc705ae538eeb/CONTRIBUTING.md#commit-conventions), so I suggest to split the pull request into two commits: one for package adoption, one to modernize `--replace` usage.
