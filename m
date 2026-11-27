From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matio: 1.5.30 -> 1.6.0
Date: Fri, 27 Nov 2026 06:13:05 +0000
Message-ID: <593969.c7211324061@nixpkgs.nixlore.dev>
In-Reply-To: <593969@nixpkgs.nixlore.dev>
References: <593969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593969#issuecomment-7211324061
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwillikers I noticed you made a change in #357235 to fix cross builds. Could you please test with this PR's changes? I tested an aarch64 cross build and it worked as expected.

I am asking because with `ac_cv_va_copy=1`, matio falls back to a memcpy copy of va_list, and on x86_64-linux matdump segfaults whenever it prints a message, even when just listing a file. Upstream's test suite had 145 failures with 1.5.30 and 175 with 1.6.0. With `ac_cv_va_copy=C99`, all 3021 tests pass on x86_64-linux, aarch64-linux and aarch64-darwin.

Reference: https://github.com/tbeu/matio/blob/86c18781e268fb96c57f5eeb4fd1ec4113f91c4c/config/matio_va_copy.m4#L89-L90
