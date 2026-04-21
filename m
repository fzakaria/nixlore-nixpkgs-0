From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_python3Packages.sendspin_5.9.0_=E2=86=92_7.?= =?utf-8?q?0.0?=
Date: Tue, 21 Apr 2026 03:43:10 +0000
Message-ID: <511908.c4285779293@nixpkgs.nixlore.dev>
In-Reply-To: <511908@nixpkgs.nixlore.dev>
References: <511908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511908#issuecomment-4285779293
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires an update to `aiosendspin==5.1.0`. Upgrading to `5.0.0` works fine, but I have a bunch of test failures on `5.1.0`. Out of this [diff](https://github.com/Sendspin/aiosendspin/compare/5.0.0...5.1.0), it seems like https://github.com/Sendspin/aiosendspin/commit/fb574207d3e4185728b09112b73c0fe8de57bcdf is likely the culprit. This introduces different behavior based on platform, but GHA is passing on linux and the tests are running fine when I run them directly via pytest on the same machine I'm building on. Maybe nix is doing something with the clock that I'm not familiar with.
