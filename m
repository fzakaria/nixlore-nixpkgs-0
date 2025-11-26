From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Wed, 26 Nov 2025 02:50:51 +0000
Message-ID: <464475.c3578700056@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3578700056
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a +5% CPU time performance overhead during full-`pkgs` evaluation after adding the `fetchgit` changes, which is quite surprising.

@xokdvium mentioned a potential CPU time regression introduced in Nix 2.32.2 and remediated in Nix 2.32.3. We need local benchmark with Nix 2.32.3 to see if this PR is affected, and hopefully someone could help bump Nixpkgs's Nix version to 2.32.3.

Update:

The same performance overhead doesn't show up in PR #462032, so I suspect it's just transient.

Update:

The performance overhead is still there after rerun. I suspect it is caused by the dynamic attribute name (`{ ${if allowRequisites != null then "allowRequisites" or null} = allowRequisites; }`)
