From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lark-oapi: 1.7.3 -> 1.7.4
Date: Wed, 21 Oct 2026 14:56:13 +0000
Message-ID: <573617.c6319091288@nixpkgs.nixlore.dev>
In-Reply-To: <573617@nixpkgs.nixlore.dev>
References: <573617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573617#issuecomment-6319091288
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this for now — the CI failure is not caused by this packaging change.

lark-oapi 1.7.4 ships a flaky test that fails on loaded builders:

    lark_oapi/channel/tests/test_client_lifecycle.py::test_stop_during_pre_ws_start_prevents_late_ws_creation
    assert not True   # 1 failed, 657 passed

The test races `FeishuChannel.stop()` against the in-flight bot identity fetch:
`stop()` tears down the background event loop without cancelling the pending
identity coroutine, so the `start()` thread can block for up to 10s in
`_fetch_bot_identity_sync()` while the test only joins it for 2s. It passes on
idle builders (aarch64-linux, local runs) and fails on loaded ones
(x86_64-linux in ofborg), and the test is unchanged in 1.7.5.

Upstream issue: https://github.com/larksuite/oapi-sdk-python/issues/159

I'll resubmit the bump once the upstream fix is released.
