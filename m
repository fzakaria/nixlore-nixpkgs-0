From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Thu, 04 Sep 2025 23:02:13 +0000
Message-ID: <439791.c3256168595@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3256168595
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I set OCAMLPATH and now it works! What do you both think of the way I've done it?

I notice that Coq packages have the ability to opt in to have this path made available via `mlPlugin = true;`. Maybe technically the right thing to do here would be to only set this OCAMLPATH for such packages. But I think there is already a bit much Coq packaging logic necessary to make this work. 

On the Coq side, I would love to see something like a `coq.withPackages` function which would help you set up a working environment. (Similar to how `python.withPackages` works.) It seems like the current Coq support revolves only around `nix-shell` usage.
