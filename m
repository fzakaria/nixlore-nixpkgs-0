From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-* fix build errors
Date: Mon, 14 Sep 2026 15:20:54 +0000
Message-ID: <563117.c5666315215@nixpkgs.nixlore.dev>
In-Reply-To: <563117@nixpkgs.nixlore.dev>
References: <563117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563117#issuecomment-5666315215
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built on aarch64-linux on the second attempt. Flakiness:
> 
> ```
> FAILED test_devpi_server/test_mirror.py::TestMirrorStageprojects::test_simplelinks_timeout - AssertionError: assert not True
> ==== 1 failed, 1136 passed, 1 deselected, 30 warnings in 428.65s (0:07:08) =====
> ```

my gut feeling says this test is flakey on upstream when using slower hardware than the project anticipates: https://github.com/devpi/devpi/blob/38af84e12edea8f429ebb89b39e997b585f91884/server/test_devpi_server/test_mirror.py#L1079-L1117

we should probably deselect it, flakey tests are the worst
