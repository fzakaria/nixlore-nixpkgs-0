From: "fred-drake" <fred-drake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sun, 07 Jun 2026 19:45:30 +0000
Message-ID: <528966.c4643808090@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#issuecomment-4643808090
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-darwin failure was the checkPhase: the test suite uses \`httptest.NewServer\`, which binds a loopback socket, and the Darwin sandbox blocks local networking by default (`bind: operation not permitted` on `[::1]:0`). The Linux sandbox provides loopback, hence it only failed on Darwin.

Fixed by adding \`__darwinAllowLocalNetworking = true;\`. Reproduced the failure locally with \`nix-build -A traceway --option sandbox true\` and confirmed checkPhase now passes (`ok github.com/tracewayapp/traceway/cli/cmd/traceway`) with the flag in place. Force-pushed.
