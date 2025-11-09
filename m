From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 19:29:50 +0000
Message-ID: <458241.c3508728805@nixpkgs.nixlore.dev>
In-Reply-To: <458241@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#issuecomment-3508728805
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3.pkgs.curl-cffi` builds on master (x86_64-linux), so what's the point of this PR? Enabling the websocket tests? It doesn't look like it should be part of ZHF.

P.S. The first iterations of this PR tried to disable specific tests, apply patches, etc. to get it working. But threads were still dying after Pytest reported success and would crash in the checkPhase. Now it looks like a websocket-specific fix, but that's only after exhausting the other possible avenues (short of `doCheck = false;`).

P.P.S. It's not "the websocket tests" -- the websockets part is central to the majority of tests.
