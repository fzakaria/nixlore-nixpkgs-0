From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Thu, 04 Sep 2025 10:02:31 +0000
Message-ID: <439791.c3252907216@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3252907216
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point @skeuchel, thanks! I just fixed that. The problem with 9.0 seems to still exist though.

@proux01, is it possible there's some extra steps that you need to do to make a package like `coqPackages.bignum` available to import? As you can see [here](https://github.com/codedownio/nixpkgs/blob/1828f2c81105c18f98e1d4bb8ed2ee2cbda9144d/pkgs/applications/editors/jupyter-kernels/coq/default.nix#L74-L81), for versions >= 9.0, we set `ROCQPATH` to a list of package paths. This has always worked for versions below 9.0.

(Is there an easy way in Nixpkgs to get a Coq/Rocq REPL that has access to some packages from `coqPackages`? If so I'd be curious if that method works with 9.0. I've looked through the Coq section in the Nixpkgs manual, but it seems to only cover developer topics like defining new packages.)
