From: "makeev" <makeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alphai-tui: init at 0.36.0
Date: Wed, 30 Sep 2026 06:19:35 +0000
Message-ID: <562488.c5905359214@nixpkgs.nixlore.dev>
In-Reply-To: <562488@nixpkgs.nixlore.dev>
References: <562488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562488#issuecomment-5905359214
X-GitHub-Login: makeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tracking this down, and for checking the two changes one at a time. Both are in 75796c0, along with a bump to 0.27.0 (released today; it adds Tiingo as a price source and more tests that bind a mock server on localhost).

My earlier build had the sandbox off, which is why it missed this. Rebuilt with `sandbox = true` on aarch64-linux:

| build | result |
|---|---|
| without `SSL_CERT_FILE` | 227 passed, 180 failed, "No CA certificates were loaded from the system" |
| with both changes | 407 passed, 0 failed; `versionCheckHook` finds 0.27.0 |

nixfmt is clean, and the maintainer-list hunk still applies on master.
