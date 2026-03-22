From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd_3_{4,5,6}: update
Date: Sun, 22 Mar 2026 15:39:56 +0000
Message-ID: <502215.c4106474472@nixpkgs.nixlore.dev>
In-Reply-To: <502215@nixpkgs.nixlore.dev>
References: <502215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502215#issuecomment-4106474472
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That failure isn't related to this bump, I think. Also we've discussed this in https://github.com/NixOS/nixpkgs/pull/435349, sadly `python-etcd` is just very out of date. No explicit python 3.14 support has ever been added. The 3.13 build does seem to be still working:
- https://hydra.nixos.org/job/nixpkgs/unstable/python313Packages.python-etcd.x86_64-linux/all
- https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.python-etcd.x86_64-linux/all

I suppose we could open up an issue/pr with something like `patches = [ ... ] ++ lib.optionals (python.pythonAtLeast "3.14") [ ./python-3.14.patch ];`?
