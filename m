From: "shmul95" <shmul95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: fix rendering with non-C numeric locales
Date: Mon, 07 Dec 2026 09:06:02 +0000
Message-ID: <539457.c7477110500@nixpkgs.nixlore.dev>
In-Reply-To: <539457@nixpkgs.nixlore.dev>
References: <539457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539457#issuecomment-7477110500
X-GitHub-Login: shmul95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Xu-jinhua, you have a PR open on nixpkgs for an issue I also ran into, and I fixed the merge conflict on your PR in https://github.com/Xu-jinhua/nixpkgs/pull/1. Would you be able to look at it and merge it so the fix can land in nixpkgs, or should I open a standalone PR that supersedes this one?

To fix it I basically just took current master's `linux.nix` (the `makeShellWrapper` version) and added the one line `--set LC_NUMERIC C`. Built it, ran it under `LC_NUMERIC=fr_FR.UTF-8`, and the icons and window controls render. Heads up that the PR diff will look big, since your branch is based on July master; against current master it's just that one line.
