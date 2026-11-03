From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Tue, 03 Nov 2026 22:03:57 +0000
Message-ID: <561044.c6616547259@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6616547259
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue and fix are up: zitadel/zitadel#13039 and zitadel/zitadel#13040.

The fix is a single idempotent `CREATE TYPE eventstore.command2` block at the top of step 64, the same one step 70 already has. I reproduced the failure locally (v2.71.7 database, then v4.20.1 `setup` fails at step 64 exactly as in the log above) and checked that v4.20.1 with the fix migrates the same database, keeps its data, and still works on fresh databases and on databases that already ran step 64.

Until that lands, the manual `CREATE TYPE` from my earlier comment is the workaround. I'll give upstream some time before deciding how to handle it here.

(Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.)
