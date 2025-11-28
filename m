From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Fri, 28 Nov 2025 06:34:08 +0000
Message-ID: <465497.c3588084878@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3588084878
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, wouldn't this only occur when upstream changes tags retroactively?

Not only _change_. It can happen if they _add_ a tag anywhere that `git describe` finds quicker than the previous tag (EDIT: s/commit/tag/).

> That's not a case our regular fetchgit can handle gracefully either.

Right, if you specify `fetchgit { tag = ...; }` instead of `{fetchgit { rev = ...; }`. (Hm, I haven't though about that before.)
