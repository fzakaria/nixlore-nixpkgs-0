From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 22:02:43 +0000
Message-ID: <582335.c6589587511@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#issuecomment-6589587511
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102220243.CHs0bzIfIrFt6hki0ecN6N8ZBX2Mg6ILjYLSqucioiQ@z>

Agreed. I revised the PR in 82dad3214423af8f50500aa7eccd01edd67acdfa to use the existing nixpkgs `chromium` package directly.

The separate pinned Chrome for Testing derivation and its version check are removed. Browser engine updates now follow the existing Chromium package, independently of T3 releases, reusing its source build and maintenance. Both setup diagnostics and rendering use that dependency, and the AppArmor profile matches Chromium’s actual executable.

Compatibility checks passed with T3 Code v0.1.6 and Chromium 156.0.8078.79: T3’s screenshot/layout-measurement functions and Playwright incognito/persistent contexts, with the sandbox enabled. The full package build, a new NixOS VM regression test for empty/stale caches and sandboxed rendering, and the AppArmor attachment VM also pass. The description now covers this implementation and validation.

Assisted by Codex (gpt-6.1-sol).
