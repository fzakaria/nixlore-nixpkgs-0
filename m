From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 06 Oct 2026 19:14:16 +0000
Message-ID: <541612.c6023636728@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-6023636728
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some digging, and there was a race in `MediaCoverServiceFixture.should_release_all_blocked_overflow_producers_when_shutdown_starts`, so that's why it was intermittently passing. I submitted whisparr/whisparr-eros#947 to fix it upstream and vendored the patch until that gets merged.

Added `DOTNET_SYSTEM_NET_DISABLEIPV6=1`, which solved half of the darwin issues. I had to also export `CFFIXED_USER_HOME="$HOME"` on darwin to get a writable `HOME`. Looks like everything is working there now.

The `nixpkgs-manual.tests.manpage-urls` failure still left looks like it's caused by gnu.org being down right now.
