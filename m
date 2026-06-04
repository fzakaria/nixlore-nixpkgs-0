From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ci/eval/compare: mass rebuids will ping non-relevant maintainers
Date: Thu, 04 Jun 2026 03:00:47 +0000
Message-ID: <516896.c4618564195@nixpkgs.nixlore.dev>
In-Reply-To: <516896@nixpkgs.nixlore.dev>
References: <516896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516896#issuecomment-4618564195
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 and 2 are possible, but don't really solve this problem except in the specific case of `all-packages.nix`. That is, e.g., `python-packages.nix` would still have this problem. I assume there are other files, perhaps not in `pkgs/top-level`, that have similar issues too. I would merge a PR that does either of these.

3 is not possible, I think, given the information that is available to us about definition locations. (I guess we could run a parser and try to find the complete definition, from the attrname, that the package maps to? But that would likely be too slow...)

I think the real solution here, though, is either something like RFC 197, or at least nixpkgs-vet support for additional by-name directories like my work in NixOS/nixpkgs-vet#180. I will be able to make progress on the latter once 25.11 goes out of support this month.
