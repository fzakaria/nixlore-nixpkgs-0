From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] python3Packages.curl-cffi:fix race condition that causes intermittent crash after pytest ends
Date: Mon, 03 Nov 2025 18:01:59 +0000
Message-ID: <457592.c3481830244@nixpkgs.nixlore.dev>
In-Reply-To: <457592@nixpkgs.nixlore.dev>
References: <457592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457592#issuecomment-3481830244
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this really the correct fix? the `conftest.py` doesn't contain any unit tests, but only helper functions. The log file you mentioned, has a coredump in it, so that seems like the most probable failure cause

You're right, it isn't the correct fix. Once I dug into it, the problem is that the websocket `echo` handler runs forever and fails when the sending side closes the socket unexpectedly. In our case, this is happening in the post-pytest teardown: if the server closes its side before `echo` is killed, the websocket throws an exception.

Fixes:
1. Filed https://github.com/lexiforest/curl_cffi/issues/657
2. Disabled `test_websocket` which triggered this.
3. Also discovered a "pytest hangs forever" bug and disabled that test.
