From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sqlite, sqlite-analyzer: 3.51.2 -> 3.53.3 (CVE-2026-11822, CVE-2026-11824)
Date: Wed, 14 Oct 2026 17:42:52 +0000
Message-ID: <553231.c6174567131@nixpkgs.nixlore.dev>
In-Reply-To: <553231@nixpkgs.nixlore.dev>
References: <553231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553231#issuecomment-6174567131
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI bypassed. I don't think it could be related to the commits in this PR. (and adding current staging-26.05 didn't seem to help)

unfortunately, it was caused by this pr. https://github.com/NixOS/nixpkgs/pull/553231/commits/55495fcd009908af05262ecdb32e6f1bf03ee29e uses dynamic attrs, which was fine for lix on unstable since it was in a `finalAttrs` set, but it's still in `rec` here on stable. since the dynamic attrs were just for rebuild avoidance, but this is staging-26.05, i put up a simple fix at #574077 which simply reverts the rebuild avoidance.
