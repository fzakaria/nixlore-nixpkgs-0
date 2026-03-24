From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Tue, 24 Mar 2026 05:21:36 +0000
Message-ID: <490230.c4115477031@nixpkgs.nixlore.dev>
In-Reply-To: <490230@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#issuecomment-4115477031
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried swapping `playwright-cli` over to nixpkgs `playwright-test` / `playwright-core` to align the library and browser bundle, but that breaks runtime with current nixpkgs Playwright: `playwright-cli` imports `playwright/lib/cli/client/program`, and nixpkgs `playwright-test` 1.58.2 does not export that path.\n\nI backed that change out and added an install-time smoke check instead so the build now executes `playwright-cli --version` and catches this class of runtime breakage during packaging. The remaining version-skew concern is still real, but it looks like fixing it cleanly would require updating nixpkgs Playwright itself to a compatible revision rather than just swapping dependencies in this package.

Thanks for investigating.
Please add a comment in the package explaining why we use the vendored playwright instead of the nixpkgs one, so future contributors don't go down the same path.
