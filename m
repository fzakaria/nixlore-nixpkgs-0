From: "yottanami" <yottanami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findent: fix install-check phase
Date: Thu, 27 Aug 2026 10:04:19 +0000
Message-ID: <549905.c5437448218@nixpkgs.nixlore.dev>
In-Reply-To: <549905@nixpkgs.nixlore.dev>
References: <549905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549905#issuecomment-5437448218
X-GitHub-Login: yottanami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The three failing checks (\`Check / manual-file-edits\`, \`Eval / aarch64-linux\`, \`unlock\`) are all the same root cause, unrelated to this change: every one failed at the "Getting action download info" step with "Service Unavailable" / "Internal Server Error" in the 15:16-15:31 UTC window on 2026-08-06, i.e. a GitHub Actions outage, not anything in the diff. \`ofborg\` and the other Eval/Build/Lint jobs on the same commit are all green.

I don't have rerun permission on this repo's Actions as an outside contributor. Closing/reopening to see if that triggers a clean run; if not, this needs a maintainer to re-run the failed jobs.
