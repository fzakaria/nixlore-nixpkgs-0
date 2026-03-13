From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.kicost-digikey-api-v3: init at 0.1.3
Date: Fri, 13 Mar 2026 17:24:08 +0000
Message-ID: <497926.c4056733947@nixpkgs.nixlore.dev>
In-Reply-To: <497926@nixpkgs.nixlore.dev>
References: <497926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497926#issuecomment-4056733947
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, `kicost` depends on `kicost-digikey-api-v4` and `kicost-digikey-abi-v3`. In my opinion, it doesn't make sense to build `kicost` without these two dependencies being available in `nixpkgs`. https://github.com/hildogjr/KiCost/blob/master/requirements.txt

`kicost` is recent enough to be added (though I have to wonder how many people will use it. Do you have a URL for an active user forum or another way to show its audience?)

I would build a single PR with kcost and its dependencies, one commit for each. Since the dependencies have release numbers, you can continue to package them in their own derivations (as opposed to building them in a `let` statement in `kicost`.

General feedback:
1. Replace `rec` with `(finalAttrs:` in any python package. You'll need to add a `finalAttrs.` prefix to any top-level attribute you reference. Why? `finalAttrs` is the standard in nixpkgs for making a package overridable (say, if you needed to pin a dependency's version in a derivation). `finalAttrs` wasn't supported for Python until last year, which is why you see so many `rec` keywords. New Python packages should use `finalAttrs` as should packages being updated in a PR.
2. Keep `meta.description` short. You can add a `longDescription` if needed, but it rarely is.
3. If possible, add `meta.changelog` to point to a README or the latest release tag.
