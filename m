From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_?= =?utf-8?q?case_of_non-matching_v=E2=80=A6?=
Date: Sun, 31 Aug 2025 19:07:03 +0000
Message-ID: <438558.r3171763086@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558#pullrequestreview-3171763086
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> check = x: t1.check x || t2.check x;

&mdash; old nixpkgs `types.either`

The root cause is still the freeform logic continuing despite `headError != null`, right?
Could we move this check to evalModules/freeform? Then we can 
- know which submodule is wrong and report a better message
- not weaken and confuse other uses of either
- maybe emit fewer messages (one per submodule instead of per freeform definition, but also I haven't verified)

I suppose we may need something like `valueMeta.deprecatedUncheckedValue` in order to extract the merged value, and then freeform can fall back to that when `headError != null`.

> Unfortunately some could argue that this behavior has become a "feature".


I suppose other callers of the type interface might have a similar problem, but let's at least start by considering that a bug on their end. Merge without check should always have been considered "undefined behavior" IMO.
What we should do though, is document this problem in the release notes as a breaking change.
