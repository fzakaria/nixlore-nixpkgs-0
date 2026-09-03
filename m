From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.kicad-python: 0.5.0 -> 0.8.0
Date: Thu, 03 Sep 2026 14:43:17 +0000
Message-ID: <559403.r5103281518@nixpkgs.nixlore.dev>
In-Reply-To: <559403@nixpkgs.nixlore.dev>
References: <559403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559403#pullrequestreview-5103281518
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Another couple of issues:

 - headerkit needs conditional tomli; pytest-tripwire needs tomli and exceptiongroup.
 - Upstream explicitly skips all PyPy builds of the new pynng because headerkit’s vendored cindex is incompatible. Add disabled = isPyPy.
 - pytest-tripwire propagates 19 optional integrations as base dependencies, producing a 534.9 MiB closure. These should preferably be optional dependencies and added to test inputs.
 - License: headerkit declares MIT AND Apache-2.0 WITH LLVM-exception upstream, but the package lists only MIT.
