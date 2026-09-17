From: "robotron2084" <robotron2084@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Thu, 17 Sep 2026 03:32:22 +0000
Message-ID: <563241.c5708050734@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5708050734
X-GitHub-Login: robotron2084
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit of digging here to best understand what a real fix would look like for nix and the patch @adamcstephens has proposed is likely the best short term fix for nixpkgs. The underlying issue is not in Opencode, but with Bun. It seems that [the 1.4.1 release](https://bun.com/blog/bun-v1.4.1) involved some big changes to `--splitting` and it caused this regresion. 

Here is the [closest issue](https://github.com/oven-sh/bun/issues/42837) in their repo that needs to be fixed. I'm not familiar with the internals of the bun compiler so I don't know how deep I want to go there. But I did locally get a 1.4.1 compiled opencode 1.18.31 with the postPatch substitution adamcstephens posted. I can get a PR together if it helps. (full disclosure this would be my first nixpkgs PR).

Edit: Pull request added!
