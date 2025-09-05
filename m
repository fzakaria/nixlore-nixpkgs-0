From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-kernel: fix breakage from Python 3 update and handle Rocq update
Date: Fri, 05 Sep 2025 13:32:40 +0000
Message-ID: <439791.c3258373362@nixpkgs.nixlore.dev>
In-Reply-To: <439791@nixpkgs.nixlore.dev>
References: <439791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439791#issuecomment-3258373362
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I set OCAMLPATH and now it works! What do you both think of the way I've done it?
> 
> I notice that Coq packages have the ability to opt in to have this path made available via `mlPlugin = true;`. Maybe technically the right thing to do here would be to only set this OCAMLPATH for such packages. But I think there is already a bit much Coq packaging logic necessary to make this work.
> 
> On the Coq side, I would love to see something like a `coq.withPackages` function which would help you set up a working environment. (Similar to how `python.withPackages` works.) It seems like the current Coq support revolves only around `nix-shell` usage.

I took a look at how the OCAMLPATH is constructed elsewhere, and the other places pretty much do the same thing. I don't have any suggestions on how to improve it. You could shave off some characters by using [concatMapStringsSep](https://github.com/NixOS/nixpkgs/blob/44db9c3ace8c0044a53bde609bf7dc9cf3e71b38/lib/strings.nix#L197-L232).
