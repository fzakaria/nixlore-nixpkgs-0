From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adslib: 0-unstable-2021-11-07 -> 0-unstable-2026-04-27
Date: Mon, 11 May 2026 17:13:35 +0000
Message-ID: <515286.c4423048297@nixpkgs.nixlore.dev>
In-Reply-To: <515286@nixpkgs.nixlore.dev>
References: <515286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515286#issuecomment-4423048297
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds No, it's pre-existing. The segfault reproduces on the old adslib at roughly the same rate, so it's not from the bump.

Both `test_correct_route` and `test_get_ams` bind UDP 48899 in a daemon thread without `SO_REUSEADDR`. If one's receiver is still in `recvfrom` when the next test runs, the bind fails with `EADDRINUSE` and Python sometimes segfaults on shutdown.

Added a commit disabling those two tests.
