From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twilio: fix tests on Python 3.14
Date: Mon, 25 May 2026 14:45:39 +0000
Message-ID: <524031.rc3298753675@nixpkgs.nixlore.dev>
In-Reply-To: <524031.patch.4030b9e48f85@nixpkgs.nixlore.dev>
References: <524031@nixpkgs.nixlore.dev> <524031.patch.4030b9e48f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524031#discussion_r3298753675
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix

I think we should disable part of tests that truly require `aiounittest` unless that ended up disabling majority of tests. In this case:

- tests/unit/base/test_version.py
- tests/unit/http/test_async_http_client.py
- tests/unit/rest/test_client.py

only those import aiounittest.
