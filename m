From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: remove uv.lock, use nixpkgs versions of python deps
Date: Fri, 13 Mar 2026 15:37:19 +0000
Message-ID: <498788.c4056065710@nixpkgs.nixlore.dev>
In-Reply-To: <498788@nixpkgs.nixlore.dev>
References: <498788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498788#issuecomment-4056065710
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I wonder if we can build the structure inside pyenv using symlinks rather than having uv do so from wheels.

This is more difficult I think. The anki build code expects to write to that directory, and it also invokes `uv` directly, so we can't dodge `uv` too hard.

Basically, we're populating uv's cache so that anki's build tool can then successfully invoke uv.

iirc it's this code, though it could also be being run somewhere else in `build`

https://github.com/ankitects/anki/blob/1b5f60a41e8fedcb6deb86c46616ccec71cdc5b2/build/runner/src/pyenv.rs#L45-L54
