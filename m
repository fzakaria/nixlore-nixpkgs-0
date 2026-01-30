From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I get vsrocq to find libraries?
Date: Fri, 30 Jan 2026 16:29:33 +0000
Message-ID: <484870.c3824603630@nixpkgs.nixlore.dev>
In-Reply-To: <484870@nixpkgs.nixlore.dev>
References: <484870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484870#issuecomment-3824603630
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try with #478436 and `coq.withPackages (ps: [ps.stdlib ps.vsrocq-language-server])` instead of installing `rocqPackages.vsrocq-language-server` separately? My guess is that vsrocq uses its own Rocq and not the one which you installed with the Stdlib.

Regarding your question about `rocq.withPackages`, see the top of https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rocq.section.md for the explanation of why we still have `coqPackages` and the discussion in #444257 which introduced `coq.withPackages`, but the TL;DR is that a PR adding `rocq-core.withPackages` would be welcome.
