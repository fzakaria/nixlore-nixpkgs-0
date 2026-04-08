From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Wed, 08 Apr 2026 01:08:48 +0000
Message-ID: <481765.c4203155153@nixpkgs.nixlore.dev>
In-Reply-To: <481765@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#issuecomment-4203155153
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed on the community builder, fix in #507771.

Outside of comments, the file that fails to compile has not been touched in years (https://cgit.git.savannah.gnu.org/cgit/groff.git/log/src/libs/libgroff/matherr.c), so I suspect it's not this update? (Indeed, it's failing because it's a K&R-style definition, and the function has been like this for 26+ years: <https://cgit.git.savannah.gnu.org/cgit/groff.git/commit/src/libs/libgroff/matherr.c?id=e092fba45175220aeee4912da9e2b96228a798b3>.) But clang/LLVM hasn't been updated this cycle either.... I guess it doesn't matter.
