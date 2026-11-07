From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lib.modules: further performance cleanups
Date: Sat, 07 Nov 2026 01:26:48 +0000
Message-ID: <583396.c6700323249@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396#issuecomment-6700323249
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That took a long time. Thanks for the reviews, @llakala.

| | master | this PR | Δ | Δ% |
|---|--:|--:|--:|--:|
| envs | 3,870,562 | 3,290,657 | −579,905 | −15.0% |
| thunks | 5,321,675 | 4,678,052 | −643,623 | −12.1% |
| function calls | 3,399,506 | 2,868,764 | −530,742 | −15.6% |
| primop calls | 1,563,797 | 1,505,111 | −58,686 | −3.8% |
| list concats | 152,039 | 147,998 | −4,041 | −2.7% |
| attrsets | 1,431,842 | 1,351,276 | −80,566 | −5.6% |
| attrset bytes | 196,226,112 | 192,980,128 | −3,245,984 | −1.7% |
| lookups | 2,217,092 | 1,910,534 | −306,558 | −13.8% |

Here's what I changed since the first round.

- `fixupOptionType` is now idempotent, and `mergeOptionDecls` applies it itself, resolving the TODO. Callers that still apply it afterwards are  unaffected.

- Several hot paths destructure their definitions and modules instead of selecting `file`/`_file` from them, which is most of the thunk win.

- Module configs passed to `mergeModules'` now have the same `{ file, value }` shape as definitions, so definitions with no property to push down are reused as-is. `mergeModules'` is only exposed through the deprecated `private` set.

- `lib.mergeDefinitions` now requires every definition to have a `file`. Every caller in Nixpkgs already passes one.

- New regression tests: options stay lazy with respect to unmatched definitions, and `fixupOptionType` keeps submodules when applied twice.
