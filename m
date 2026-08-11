From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: only use nixpkgs ps on Linux
Date: Tue, 11 Aug 2026 03:31:34 +0000
Message-ID: <551087.c5248663128@nixpkgs.nixlore.dev>
In-Reply-To: <551087@nixpkgs.nixlore.dev>
References: <551087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551087#issuecomment-5248663128
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! I don't think we can rely on falling back to `/usr/bin/ps` here, though Darwin builds run in a sandbox, where host tools are not necessarily accessible. Removing `ps` from the inputs could therefore cause the build to fail rather than work around the flaky test.

Could we instead disable the affected `test_pgrep` test(s) on Darwin for now, with an upstream issue linked in a comment? That should keep the package buildable while making it clear that the underlying Darwin process-argument issue still needs a proper upstream fix.

- https://github.com/tomerfiliba/plumbum/issues/844
