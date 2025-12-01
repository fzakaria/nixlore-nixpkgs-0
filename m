From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openobserve
Date: Mon, 01 Dec 2025 05:22:15 +0000
Message-ID: <466672.c3594586970@nixpkgs.nixlore.dev>
In-Reply-To: <466672@nixpkgs.nixlore.dev>
References: <466672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466672#issuecomment-3594586970
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`native` implies it builds differently depending on the machine, that would destroy reproducibility and is at least unsuitable for nixpkgs. (And of course cause problems for cross compilation.)

As for the check, I looked into other packages, I guess there's not currently a good way to express that need while still having hydra cache it, at best we just have to fail at runtime. So I don't think you need to add the check, then. I'd just add a comment pointing to this issue when you add the flags in.
