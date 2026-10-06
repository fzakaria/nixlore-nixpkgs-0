From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Tue, 06 Oct 2026 13:30:29 +0000
Message-ID: <516038.r5428448503@nixpkgs.nixlore.dev>
In-Reply-To: <516038@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#pullrequestreview-5428448503
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up! I left a few suggestions inline. To check them, I built `retrom-service 0.8.4` with the `dist-only install` and `OPENSSL_NO_VENDOR`, ran it against Postgres 17, and confirmed the web UI and backend calls work.

Beyond the inline comments:
- Could you rebase and squash the history? Nixpkgs prefers no merge commits, and new packages usually come as `maintainers: add concurac` followed by `retrom,retrom-service: init at 0.8.4`.
- Also, `pq-sys` is built with bundled, so libpq gets compiled in too. Unlike OpenSSL there's no env switch for it, so I'd leave it for now.
