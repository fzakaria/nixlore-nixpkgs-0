From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 09:29:25 +0000
Message-ID: <589544.c6974493252@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#issuecomment-6974493252
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 6 packages failed to build:
>
>     * calendar-cli
>     * calendar-cli.dist
>     * python313Packages.caldav
>     * python313Packages.caldav.dist
>     * python314Packages.caldav
>     * python314Packages.caldav.dist

I asked an LLM to investigate this and the issue is that on Darwin there is no networking namespacing, so tests on python 3.13 and 3.14 conflict as they attempt to use the same ports. Building only one variant works:

---
## `nixpkgs-review` result for [#589544](https://github.com/NixOS/nixpkgs/pull/589544)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 589544 --package calendar-cli`
Commit: [`a5d77710071ad7e10097643e19ea3bc9f2d14023`](https://github.com/NixOS/nixpkgs/commit/a5d77710071ad7e10097643e19ea3bc9f2d14023) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5d77710071ad7e10097643e19ea3bc9f2d14023..pull/589544/head))
Merge: [`38e676f7224f49dd2c3bb02fd46d8df02df56fa9`](https://github.com/NixOS/nixpkgs/commit/38e676f7224f49dd2c3bb02fd46d8df02df56fa9)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/44273791917

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- calendar-cli
- calendar-cli.dist (calendar-cli.dist.dist)

---

I believe fixing is out of scope of this PR, but it should be something to keep in mind.
