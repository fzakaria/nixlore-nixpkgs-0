From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr-core: 0.1.20 -> 0.1.22, herdr-desktop: 0.1.15 -> 0.1.16
Date: Mon, 23 Nov 2026 11:01:53 +0000
Message-ID: <592043.r6020321670@nixpkgs.nixlore.dev>
In-Reply-To: <592043@nixpkgs.nixlore.dev>
References: <592043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592043#pullrequestreview-6020321670
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tests read their scratch folder from `HC_TEST_TMPDIR` and `HERDR_TEST_TMPDIR` now. The packages can set those in `preCheck` and patch only the tests that still hardcode `/var/tmp`. herdrdev/herdr-core#313 and herdrdev/herdr-app#1360 fix those upstream.

The `preCheck` lines sit outside the diff, so GitHub can't take them as suggestions:
- herdr-core's `preCheck`: `export HC_TEST_TMPDIR=$TMPDIR`
- herdr-desktop's linux `preCheck`: `export HERDR_TEST_TMPDIR=$TMPDIR`
