From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.12.0 -> 0.14.0b2
Date: Wed, 29 Oct 2025 00:09:32 +0000
Message-ID: <454616.c3459132002@nixpkgs.nixlore.dev>
In-Reply-To: <454616@nixpkgs.nixlore.dev>
References: <454616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454616#issuecomment-3459132002
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, I think I've found the cause of the test failures. Running `nixpkgs-review` on x86_64-linux, the memory usage grows without bound until the process dies with exit code 137. Now I just need to isolate the test that's failing so. This doesn't seem to happen when built one at a time from the command line, so it's going to take a bit of work to locate.

UPDATE: It's the websocket tests creating buffers without releasing them properly, causing the memory usage to balloon out of control. I'm not sure why this only seems to happen in `nixpkgs-review`, but once I can isolate it I will file an upstream bug.
