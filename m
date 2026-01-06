From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 06 Jan 2026 03:27:28 +0000
Message-ID: <437306.c3712964707@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3712964707
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not acceptable for python3Packages. Please read the docs.

The reason for the split was because the 2023 -> 2025 version bump when it was introduced broke every package that depended on it. Not because of a version check, but because of a breaking API change. This was a temporary solution to incrementally migrate dependencies until they all added support for 2025.

I was aware that this could cause problems if a package included both 2023 & 2025 transitively through it's dependencies, and I assume so were all the other reviewers. @hacker1024 specifically commented about this problem [here](https://github.com/NixOS/nixpkgs/pull/437306#pullrequestreview-3157692995) but we decided to go through with the change anyway to fix the broken packages.

I agree with @GaetanLepage that we shouldn't be pedantic about following a policy that solves a potential issue mixing transitive dependencies over fixing regressions for everything that depends on the package.

I think we need to revise the docs, it's not 100% accurate describing what the problem is:

> We also cannot package multiple versions of the same package since this may cause conflicts in `PYTHONPATH`.

> Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

There is no hard limitation that prevents us from packaging multiple versions of the same library with something like `lsprotocol_2023`, `lsprotocol_2025`. The problem is specifically when under a specific instance of `python3.withPackages` (or `dependencies` in the definition of a python package), you include packages that depend on both `lsprotocol_2023` & `lsprotocol_2025`.
