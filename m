From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: patch vtune separately
Date: Tue, 29 Sep 2026 00:19:30 +0000
Message-ID: <567830.c5881202987@nixpkgs.nixlore.dev>
In-Reply-To: <567830@nixpkgs.nixlore.dev>
References: <567830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567830#issuecomment-5881202987
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kilyanni regarding your inline comment, I checked the other components. Outside vtune, no two components ship a library with the same soname, so the global search has only one candidate for each. The only other unresolved dependency is `libcuda.so.1`, which is already ignored.

IMO, baking the dependency tree needed for per-component patching into the Nix expression is not a good idea, since it would have to follow Intel's layout on every release. So I'd rather keep it to vtune.
