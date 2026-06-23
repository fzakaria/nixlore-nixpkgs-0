From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttng-ust: fix musl crashes
Date: Tue, 23 Jun 2026 14:35:58 +0000
Message-ID: <534603.r4554301542@nixpkgs.nixlore.dev>
In-Reply-To: <534603@nixpkgs.nixlore.dev>
References: <534603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534603#pullrequestreview-4554301542
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oof, good catch, and thank you for the ping.

Don't have cores at the moment for a full staging rebuild, but cherry-picked the bump back to current master, and verified `nix build .#pkgsMusl.lttng-ust` fails. I see a number of core dumps during the test suite that look like this:

`./regression/abi0-conflict/test_abi0_conflict: line 87: 19391 Aborted                    (core dumped) LD_PRELOAD="${LIBUST1}:${LIBFAKEUST0}" "${CURDIR}/app_ust" > "$STD_OUTPUT" 2> "$STD_ERROR"`

I then cherry-picked your fix on top, and the build succeeds.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
