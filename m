From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Fri, 06 Nov 2026 14:55:28 +0000
Message-ID: <582477.c6687777241@nixpkgs.nixlore.dev>
In-Reply-To: <582477@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#issuecomment-6687777241
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing on macOS! The test suite starts an `httptest` server on localhost, which the Darwin sandbox blocks (`listen tcp6 [::1]:0: bind: operation not permitted`), so I set `__darwinAllowLocalNetworking = true` instead of skipping the tests. I reproduced the failure on aarch64-darwin by running the test binary under the sandbox's network rules, and it passes once local networking is allowed; a sandboxed rebuild on your end would confirm it.

_These replies were drafted with AI assistance; I reviewed them and the changes._
