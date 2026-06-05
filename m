From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.generated: set for script-created package sets
Date: Fri, 05 Jun 2026 08:39:42 +0000
Message-ID: <528290.c4629688599@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290#issuecomment-4629688599
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right approach. This sets `generated` based on membership in a package set, but some packages may be created manually or generated with different methods. This is, for example, the case for `haskellPackages`. It seems wrong to require manually created packages to set `generated = false;`, but only in some contexts.

Presumably, the burden should be on the generating program to output `meta.generated = true`.
