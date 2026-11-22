From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rosec: mark wasm providers as broken
Date: Sun, 22 Nov 2026 09:09:04 +0000
Message-ID: <559492.c7076964817@nixpkgs.nixlore.dev>
In-Reply-To: <559492@nixpkgs.nixlore.dev>
References: <559492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559492#issuecomment-7076964817
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not supersede the whole of #559492, and I am not closing it.

#559492 already has a working store route for 0.0.34: signed `-bin` releases, `substituteInPlace` of `SYSTEM_PLUGIN_DIR`, and `broken = true` on the source providers. It is not only a broken mark. `nixosTests.rosec` had already built under that approach.

https://github.com/NixOS/nixpkgs/pull/591653 updates rosec to 0.0.40 and uses the upstream `ROSEC_PACKAGED_PROVIDERS` mechanism so the three source-built providers are discovered and trusted by package digest. That replaces the provider half of this PR (the `-bin` packages, the discovery.rs substitution, and `broken = true`). It does not try to close this PR.
