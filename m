From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: fix db settings type
Date: Mon, 01 Sep 2025 22:14:22 +0000
Message-ID: <438700.c3243320012@nixpkgs.nixlore.dev>
In-Reply-To: <438700@nixpkgs.nixlore.dev>
References: <438700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438700#issuecomment-3243320012
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically it was always a type error, because `freeformType` should always be `attrsOf`/`lazyAttrsOf` something, as a submodule with inner `mkOption`s is by nature returning an attrset.

Prior to some other module system changes, the module system was silently just dealing with the type mismatch by not-merging definitions; now it's an actual error. Hence end-users would encounter the error and be unable to eval their configs much less build them, without this fix.

I found a few dozen other similar cases, I'll try to do a treewide at some point...
