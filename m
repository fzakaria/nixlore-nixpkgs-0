From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Tue, 07 Apr 2026 15:01:04 +0000
Message-ID: <505715.c4199980607@nixpkgs.nixlore.dev>
In-Reply-To: <505715@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#issuecomment-4199980607
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the reason. For the sandboxed build, you need to set the `-fmodules-cache-path` to the tmpdir. If the package forces `-fmodules` in a bad place, it's hard to revert that to -fno-...

Same issue in transmission, fix incoming tomorrow.
