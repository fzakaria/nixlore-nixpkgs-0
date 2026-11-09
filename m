From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: 1.23.2 -> 1.23.3
Date: Mon, 09 Nov 2026 03:45:39 +0000
Message-ID: <583474.c6731730376@nixpkgs.nixlore.dev>
In-Reply-To: <583474@nixpkgs.nixlore.dev>
References: <583474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583474#issuecomment-6731730376
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt @notohh: fails to build on current master. `cargoSetupHook` now exports `AWS_LC_SYS_USE_SYSTEM=1`, and the review builds above predate that change.

- `aws-lc-sys`: needs `aws-lc` in `buildInputs`
- `libsqlite3-sys`: then fails to link `-lsqlite3`, so it needs `sqlite`

Opened a PR to fix #585251, happy to fix future breakages for this pkg
