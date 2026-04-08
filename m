From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packcc: 3.0.0 -> 3.1.0
Date: Wed, 08 Apr 2026 01:08:12 +0000
Message-ID: <501604.c4203153448@nixpkgs.nixlore.dev>
In-Reply-To: <501604@nixpkgs.nixlore.dev>
References: <501604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501604#issuecomment-4203153448
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue is in tests trying to use `gcc` on macOS where it doesn't exist. Maybe that can be fixed by patching [this](https://github.com/arithy/packcc/blob/43001eea5899fab824abb98e450ad1f6f681b9ac/tests/test.sh#L66) to use `$CC` provided by cmake which calls the test script. I don't use macOS, so I can't really test this because ofborg builds never seem to run for those targets. I can disable tests for that platform or mark the package broken, what do you think?
