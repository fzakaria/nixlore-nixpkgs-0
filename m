From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 13.0.4 -> 14.0.0
Date: Thu, 15 Jan 2026 20:53:51 +0000
Message-ID: <480404.r3667537119@nixpkgs.nixlore.dev>
In-Reply-To: <480404@nixpkgs.nixlore.dev>
References: <480404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480404#pullrequestreview-3667537119
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream diff and manual inspection of our VM test on http://localhost:3000 look good too.

Thanks!

~~~shellSession
$ nix-build -A forgejo.tests --system x86_64-linux
/nix/store/2v2ww03air7brmv962c96k6ismmlzffy-vm-test-run-forgejo-mysql
/nix/store/a9qz3xpybr6760ssa5pb9rg18azn3x5f-vm-test-run-forgejo-postgres
/nix/store/8ymz5xwssbnynjs28pzbq0bcz933qz96-vm-test-run-forgejo-sqlite3
~~~

~~~shellSession
$ nix-build -A forgejo.tests --system aarch64-linux
/nix/store/cf748zy8xhwihslf3vh0s421avy4lc5x-vm-test-run-forgejo-mysql
/nix/store/93m3bqy3vsirm95jwz4cyjmay876mrh5-vm-test-run-forgejo-postgres
/nix/store/qbkjhz2gbf7w5mmvwcl2iy6zjscpkn84-vm-test-run-forgejo-sqlite3
~~~

PS: Our `/api/v1/version` (but not `/api/forgejo/v1/version`) differs from upstream again, but this is unrelated to this bump.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
