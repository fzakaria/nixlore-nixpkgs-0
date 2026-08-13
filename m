From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygobject3: add option to build without cairo; networkd-dispatcher: use pygobject3 without cairo
Date: Thu, 13 Aug 2026 20:24:48 +0000
Message-ID: <526138.r4931289341@nixpkgs.nixlore.dev>
In-Reply-To: <526138@nixpkgs.nixlore.dev>
References: <526138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526138#pullrequestreview-4931289341
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (12c514ff466ad9a598f717109c38065cf75efd11 at the time of writing) on `x86_64-linux`:
  - Verified that `python3{13,14}Packages.pygobject3` build and hold a runtime reference to cairo
  - Verified that `python3{13,14}Packages.pygobject3.override { withCairo = false; }` build and don't hold a runtime reference to cairo
  - Verified that `networkd-dispatcher` builds (note: haven't tested it at runtime)
- Consider fixing the commit message (`pygobject` → `pygobject3`)

Reviewed-by: thunze <thunze@users.noreply.github.com>
