From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Wed, 24 Jun 2026 12:50:17 +0000
Message-ID: <528074.c4789462751@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4789462751
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It turns out, the slow compile times of the compiler 3-4h is due the optimization flags causing 1 thread compilation time. The bootstrap llvm and compiler chain are absolute stable, nothing changes there. If you don't bootstrap again, no recompilation. Currently, all versions work with llvm20 and 21 and are locked to one. It builds one specialized llvm version that does not need any support whatsoever.

I'm doubtful that this doesn't add any maintainance burden to the LLVM team(cc @emilazy for info on this) and also as I said, your hardware is more powerful than most so i doubt that compilation will be as fast as you think it will be. 

Plus, due to nix's model, even if this bootstrap doesn't change, many things around it can so there's going to be recompilation more than you assume. I'm concerned about the impact of these changes without considering the drawbacks and tradeoffs, not to mention how it feels like my questions aren't being answered.
