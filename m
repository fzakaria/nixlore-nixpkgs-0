From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Fri, 22 May 2026 19:40:52 +0000
Message-ID: <520696.c4522202896@nixpkgs.nixlore.dev>
In-Reply-To: <520696@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#issuecomment-4522202896
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @dotlambda! All four points addressed:

- `smpclient.optional-dependencies` now exposes an `all` attribute, used by both `smpclient`'s `nativeCheckInputs` and `smpmgr`'s `dependencies`.
- The `smp` version is now pinned via `substituteInPlace pyproject.toml` (upstream's `poetry-version-plugin` reads from a git tag, which isn't available in tarball builds). This removes the need for the `pythonRelaxDeps = [ "smp" ]` workaround in `smpclient`, so I dropped it.

Force-pushed; tests still pass for `smp`, `smpclient`, and `smpmgr`.
