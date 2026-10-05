From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdbuspp,openvpn3: fix build with C++20
Date: Mon, 05 Oct 2026 14:35:39 +0000
Message-ID: <569341.c5996660551@nixpkgs.nixlore.dev>
In-Reply-To: <569341@nixpkgs.nixlore.dev>
References: <569341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569341#issuecomment-5996660551
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I see what happened. I changed `fetchpatch` to `fetchpatch2` without resetting the the hash to `fakeHash`. Since the previous patch was already in the store, it was happily re-used instead of re-building it. When I reset the hash to `fakeHash` to force a patch rebuild, I got the new hashes too.

Sorry about that… Silly mistake :)
