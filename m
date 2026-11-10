From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Tue, 10 Nov 2026 17:49:11 +0000
Message-ID: <561044.c6774823863@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6774823863
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't reacted to zitadel/zitadel#13040 within a week, so the package now carries that fix as a patch, in its own commit (`zitadel: fix setup of databases created by 2.71.x`) that can be dropped once upstream merges a fix. I also bumped to 4.20.2.

Re-tested on 4.20.2: setup of a database created by 2.71.7 fails without the patch, exactly as in the log above. With the patch, setup completes, the existing data is still there, and new data can be written. Fresh databases and databases that already ran step 64 are unaffected. The release note now mentions the patch, the smoke tests pass again, and aarch64 builds.

Marking this ready for review again. @dbalan, if you find the time, a run against your 2.71.7 setup (after a backup) would be the best real-world check.

(Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.)
