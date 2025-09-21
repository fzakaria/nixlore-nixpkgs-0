From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sun, 21 Sep 2025 11:55:43 +0000
Message-ID: <443122.c3315947042@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3315947042
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But also AFAICT the builder here does not do that

Argh, I'm such a dumbass :facepalm: 
I mis-remembered what it does when I responded, apologies!

But I do think that this is something that should be done. Like with any other hook, it's could be made possible to turn this off again with `dontAddDefaultKernelFlags` or something.

> I would indeed prefer to see a hook if possible.

Would be fine by me.

> disabling pic hardening by default, and other things that we want to do here?

I'm pretty sure that this is possible, setup-hooks can mutate the build environment and this is what we should be doing here. Though I think you need to work with `$NIX_HARDENING_ENABLE`.

The version however is a problem, right?
Another option would be to have a `buildKernelModule` which covers the vast majority (to my knowledge) of cases, but this only adds a setup-hook and fixes up the version. Then, the truly relevant portions of the build are composable in a setup-hook.
