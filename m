From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix handling of fallback URLs
Date: Mon, 15 Dec 2025 09:58:17 +0000
Message-ID: <470643.rc2618741029@nixpkgs.nixlore.dev>
In-Reply-To: <470643.rc2617401278@nixpkgs.nixlore.dev>
References: <470643@nixpkgs.nixlore.dev> <470643.rc2617401278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470643#discussion_r2618741029
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh

When I initially looked, my reaction was “let's just use arrays correctly and consistently.” But yes, spaces being invalid makes it mostly a non-issue in practice.

One potential subtlety is _what_ error you get when you pass an invalid URL with a space... If we handle arrays correctly, then the error will come from passing curl an invalid URL. With the current implementation, the error will instead show up as passing curl multiple URL fragments.

While I'd like to see this implementation cleaned up, for me it doesn't block this PR.
