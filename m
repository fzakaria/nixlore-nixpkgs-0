From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Sun, 09 Aug 2026 19:26:21 +0000
Message-ID: <550846.c5233440712@nixpkgs.nixlore.dev>
In-Reply-To: <550846@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846#issuecomment-5233440712
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filed the `config-nix-unit` failure as #550879, with a fix in #550880.

Cause, for the record: `hasDeniedUnfreeLicense` began reading `allowUnfree` before `hasUnfreeLicense`, so every package forced Nixpkgs `config` — a cycle when `config` is itself a function of `pkgs`. The fix restores the original ordering while keeping the predicate caching. `tests.config-nix-unit` goes 7/8 → 8/8 on `aarch64-darwin`, and unfree gating is unchanged across `allowUnfree` / `allowUnfreePredicate` / `allowUnfreePackages`.

Neither affects this PR — `openlogi` built on all four platforms here.
