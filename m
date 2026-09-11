From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Fri, 11 Sep 2026 07:27:23 +0000
Message-ID: <539076.c5630988601@nixpkgs.nixlore.dev>
In-Reply-To: <539076@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#issuecomment-5630988601
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I reproduced this with three certificates sharing the same account. All three services could pass the legacy-key check before the first `lego migrate` moved the account key.

I added an account-specific `flock` around both the check and the migration. The VM test now starts three certificate services concurrently from v4 account state, asserts that the migration runs exactly once, and verifies that all three certificates remain valid.
