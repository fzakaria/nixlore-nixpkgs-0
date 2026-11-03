From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Tue, 03 Nov 2026 14:27:44 +0000
Message-ID: <561044.c6606421807@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6606421807
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing, and for the license catch: it was in fact wrong in both directions. `console/` is not among the exceptions in `LICENSING.md` and is now `agpl3Only`; `apps/login/` is MIT (it also carries its own `LICENSE`), so `zitadel-login` is now `mit` rather than `agpl3Only`.

While at it, I bumped to 4.20.1, since 4.17.3 is affected by #580843 (fixed in 4.19.5), and re-ran the runtime checks from the description against it.

On v2 -> v4: I have not tested the upgrade of an existing 2.x database myself, so I'd rather not make claims about it. I don't plan to package a 3.x as a stepping stone; instead there is now a release note that points to upstream's documentation on it (the CockroachDB -> PostgreSQL mirror guide, the v3 -> v4 upgrade guide and advisory A-10017, which recommends going through >= 3.4.1 first and warns that otherwise existing JWTs may become invalid), and the module's `settings` example no longer shows `Database.cockroach`. @dbalan, what exactly failed for you? If it is something other than the forced re-login or the CockroachDB removal, I'd like to know so it can be documented.

(Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.)
