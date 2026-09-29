From: "dvershinin" <dvershinin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gixy: 0.1.21 -> 0.2.54, switch upstream to maintained gixy-ng fork"
Date: Tue, 29 Sep 2026 05:57:20 +0000
Message-ID: <568041.c5884567401@nixpkgs.nixlore.dev>
In-Reply-To: <568041@nixpkgs.nixlore.dev>
References: <568041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568041#issuecomment-5884567401
X-GitHub-Login: dvershinin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair criticism - the nixosTests.nginx breakage was mine and I should have built the test before the bump. Root cause was gixy crashing on the intentionally-broken config the test generates (zero-arg proxy_pass after writeNginxConfig's sed); fixed upstream in 0.2.55, which now skips directives nginx itself would reject so the runtime nginx -t failure the test asserts still happens. Re-submitted as #568119 with the test's node closure actually built this time: https://github.com/dvershinin/nixpkgs/actions/runs/36527770283
