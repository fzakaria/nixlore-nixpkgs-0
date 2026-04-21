From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] llvmPackages_22: init at 22.1.2
Date: Tue, 21 Apr 2026 21:17:38 +0000
Message-ID: <510867.c4291849280@nixpkgs.nixlore.dev>
In-Reply-To: <510867@nixpkgs.nixlore.dev>
References: <510867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510867#issuecomment-4291849280
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're on stable, and I'd be weary of setting those attrs in a way that could apply to other LLVM versions to avoid causing problems for users that override (even if it's not really supported), so I'd just bypass the queue after making sure the other checks (and the other nixpkgs-vet checks) pass.

If we were on master, I'd try to set __structuredAttrs and/or strictDeps in whichever file(s) in `pkgs/development/compilers/llvm` have the mkDerivation calls, but if that's not feasible bypassing would be fine there too IMO. This check is mostly intended for actually-new packages.
