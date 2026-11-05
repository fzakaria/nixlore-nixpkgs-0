From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gotenberg: use upstreams forked unoconv
Date: Thu, 05 Nov 2026 13:40:20 +0000
Message-ID: <578404.c6659457682@nixpkgs.nixlore.dev>
In-Reply-To: <578404@nixpkgs.nixlore.dev>
References: <578404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578404#issuecomment-6659457682
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean picking the whole series onto 26.05, i.e. 8.34.0 → 8.35.0 (31a38a0796), 8.35.0 → 8.36.0 (4aae1f6334) and then a996e5dd1d, each with `-x`? a996e5dd1d on its own applies textually, but it brings unoconverter 0.4.0, while Gotenberg 8.34.0 on 26.05 pins 0.3.0 in its [build/Dockerfile](https://github.com/gotenberg/gotenberg/blob/v8.34.0/build/Dockerfile#L91). That is why this PR uses 0.3.0 instead of 0.4.0; with the series the difference goes away, because 8.36.0 pins 0.4.0.

I'm fine with the series if you accept the `HTTP_PROXY`/`HTTPS_PROXY` change from 8.35 (details in #578405). Note that 8.36 still exports OTEL by default, so #578405 stays relevant unless we go to 8.37+.
