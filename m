From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl, fetchgit: use `__structuredAttrs = true` and pass `curlOptsList` and `sparseCheckout` as lists
Date: Sat, 13 Dec 2025 19:36:00 +0000
Message-ID: <464475.c3649740647@nixpkgs.nixlore.dev>
In-Reply-To: <464475@nixpkgs.nixlore.dev>
References: <464475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3649740647
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this is way too advanced for me, I can only describe the symptoms I see from afar:
Both #470504 and #470503 fix the CA error in my case, but still changes to curlOpts in the netrcPhase are lost and probably this is another side effect of `__structuredAttrs=true`. For example for injecting additional headers to curl as in [fetchgitlab](https://github.com/NixOS/nixpkgs/blob/bbf9be8f5037674db1a5875f6831f5d9f3570c7b/pkgs/build-support/fetchgitlab/default.nix#L97) doesn't work any more, and probably neither does passing creds via a netrc file (e.g. fetchgithub).
I see the correct args (`--header @./private-token --netrc-file /build/netrc`) passed if I echo curlOpts [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L342), but then they are missing inside fetchurl/builder.sh.
