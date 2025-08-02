From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uv: init
Date: Sat, 02 Aug 2025 01:49:00 +0000
Message-ID: <429813.c3146108111@nixpkgs.nixlore.dev>
In-Reply-To: <429813@nixpkgs.nixlore.dev>
References: <429813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429813#issuecomment-3146108111
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we set UV_PYTHON environment variable in the uv package derivation instead?

An interesting idea, but a deviation from the expected behaviour of nixpkgs' `uv` from the one distributed by astral, so I'm not comfortable making it; we'd be distributing a nixpkgs specific version of Python along for / with `uv`, which could lead to unexpected behaviour downstream.

> a.) they would be pinned to use different versions of Python interpreter

Ideally this would be handled via [requires-python](https://docs.astral.sh/uv/reference/resolver-internals/#requires-python), which allows bounding the version of the Python interpreter used to run the project.

> b.) uv.lock can't be synced across the project, since the source attribute would keep changing based on what kind of system you are executing uv on.

Ideally there should be One Good Way to build a project, and to have everyone stick to it; This way, such changes (`{ editable = "." }` changing to `{ virtual = "." }`) won't happen.
I was previously unaware of this change in `uv.lock`, but I suspect that sticking to the One Good Way will prevent this. 

> The way I think about uv is that it serves as a self-contained Python installer [...], where you can switch to an arbitrary version of the toolchain.

While `uv` does have this feature, its primary functionality is to install and resolve Python packages.
This switching to arbitary versions of the toolchain would actually fit perfectly with `UV_PYTHON`, which would allow one to specify `UV_PYTHON=pkgs.python3{10,11,12,13,14}`, and switch at will.

If something should come of this PR, I'd prefer it to be amending `uv`'s package's `longDescription`. I've opened #430257  for discussion related thereto.
