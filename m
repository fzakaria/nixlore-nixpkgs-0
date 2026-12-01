From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rosec: 0.0.34 -> 0.0.40 and trust packaged wasm providers
Date: Tue, 01 Dec 2026 02:35:47 +0000
Message-ID: <591653.c7298786353@nixpkgs.nixlore.dev>
In-Reply-To: <591653@nixpkgs.nixlore.dev>
References: <591653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591653#issuecomment-7298786353
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split into six commits; the tree is unchanged (`ab118b88`):

1. `rosec: 0.0.34 -> 0.0.40` — host bump. The three providers inherit `src` and `version` from rosec, so their cargo hashes have to move with it; their packaging changes are in the next commits.
2. `rosec-bitwarden-pm: install the wasm provider and its policy sidecar`
3. `rosec-bitwarden-sm: install the wasm provider and its policy sidecar`
4. `rosec-gnome-keyring: install the wasm provider and its policy sidecar`
5. `rosec: embed packaged wasm provider digests` — `ROSEC_PACKAGED_PROVIDERS`
6. `nixos/tests/rosec: cover packaged providers`

On direction: this PR uses the packaging hook upstream added in 0.0.38, so the providers stay source-built and `rosecFull` keeps working. #559492 goes the other way: prebuilt `-bin` packages, source providers marked broken, `rosecFull` removed. The two overlap on the provider half, so which one would you prefer to land first? Either is fine by me; #559492 is still useful as a reference even if this one goes first.
