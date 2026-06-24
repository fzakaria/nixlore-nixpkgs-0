From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylru: 1.2.1 -> 1.3.1
Date: Wed, 24 Jun 2026 17:36:45 +0000
Message-ID: <534681.c4792030165@nixpkgs.nixlore.dev>
In-Reply-To: <534681@nixpkgs.nixlore.dev>
References: <534681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534681#issuecomment-4792030165
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does pytestCheckHook work?

I tried it, but pytestCheckHook does not work for this upstream test file.

 By default it collects 0 tests because the file is named test.py. With enabledTestPaths = [ "test.py" ], pytest collects the helper function def test(a, b, c, d, verify) and fails because those arguments are treated as fixtures.

Upstream's intended entry point is python test.py, so the explicit checkPhase is the
minimal working check here.
