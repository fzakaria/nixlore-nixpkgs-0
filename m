From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chawan: 0.2.2 -> 0.3.0
Date: Wed, 26 Nov 2025 17:43:24 +0000
Message-ID: <464253.c3582522086@nixpkgs.nixlore.dev>
In-Reply-To: <464253@nixpkgs.nixlore.dev>
References: <464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464253#issuecomment-3582522086
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the helpful advice!

I was struggling with the dependency because removing `curlMinimal` from `buildInputs` caused `libssh2` errors during nix build. I was unsure if moving it to `nativeBuildInputs` was the correct solution.
However, substituting `curlMinimal` with `openssl` and `libssh2` clarifies the dependency structure.

By removing the `MANCHA_MAN` setting that forced `mandoc` use, the `mancha -k` problems appear resolved.

I removed the wrapper for `cha`, only keeping `wrapProgram $out/bin/mancha ${makeWrapperArgs}`. Is this configuration correct for the intended purpose of the environment variables?
