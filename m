From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Wed, 12 Aug 2026 10:18:33 +0000
Message-ID: <548582.rc3765518015@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3744986374@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3744986374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3765518015
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -79,6 +67,27 @@ buildPythonPackage rec {
> [...]
> +
> +  nativeCheckInputs = [
> +    gdb
> +    numpy
> +    ncurses
> +  ];
> +
> +  env.LC_ALL = "en_US.UTF-8";

The question really was "is this still needed", but there was no answer on whether it actually is. So, is it? If no, why not? Why is this there in the first place?

It is silly that there are 29 occurrences in nixpkgs of this, 28 without comments. Commits like https://github.com/NixOS/nixpkgs/pull/54599/changes/74fa1860ddb6e64029b565e38f3b51bec0439a67 add it without comment, and then commits like https://github.com/NixOS/nixpkgs/pull/466236/changes/b402b8183c3dd78057a628b9bef788b708448053 remove it without commit message why it isn't needed anymore. **Nixpkgs really needs better comment culture**, otherwise we're just cargo-culting copy-pasting code snippets around without being able to know immediately what they are good for.

Props to @paparodeo who in commit https://github.com/NixOS/nixpkgs/commit/01299c081f87c6f5c7c42c6c41f4511e7732b7b5 actually commented what this is good for.

---

So from the above-mentioned https://github.com/NixOS/nixpkgs/pull/466236/changes/b402b8183c3dd78057a628b9bef788b708448053 it sounds like that _may_ not be needed anymore, but the commit message doesn't say if it isn't needed because Darwin or what changed in general, or if it isn't needed anymore for _that specific package_. I don't have Darwin, so I can't really check. Thus, and to keep the fix minimal, I will re-instantiate this line, given that as mentioned in https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3745411109 `cython_0` will be dropped in the future anyway.
