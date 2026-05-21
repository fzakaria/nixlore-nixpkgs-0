From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Thu, 21 May 2026 12:58:32 +0000
Message-ID: <521248.c4508479481@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4508479481
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @mkg20001 for your research! In your diffoscope output the changed properties are "File change counter" and "The version-valid-for number" with values `0003` -> `0004` as per the [SQLite header documentation](https://sqlite.org/fileformat.html). I'm not sure about other non-determinisms that you or your agent mentioned, but I believe replacing the SQLite database with a dump is the best fix and we shouldn't try to patch the DB in the final output of `fetchPnpmDeps`.

Even though there are still only a few packages depending on pnpm 11, I think we should guard the SQL dump implementation with a new [`fetcherVersion`](https://github.com/NixOS/nixpkgs/blob/f57ca2e433aeae0ee5a015f9a9e8144b31e7b282/doc/languages-frameworks/javascript.section.md#pnpm-fetcherversion-javascript-pnpm-fetcherversion) to not break existing hashes.

Also some LLM policy recently changed and the model must be in `Assisted-by`, see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/102fd2f9b98c5799d150bed92f8b00745bc2e7ad/CONTRIBUTING.md#transparency).
