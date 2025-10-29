From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Wed, 29 Oct 2025 17:57:52 +0000
Message-ID: <456256.c3462887031@nixpkgs.nixlore.dev>
In-Reply-To: <456256@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#issuecomment-3462887031
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel fairly comfortable saying that this is an issue in Nix-land and that upstream shouldn't worry about it. We're providing a weird macOS environment that doesn't have dtrace, it's on us to make it work. This patch will work fine, and in the future we should be able to remove it by supporting dtrace.

This is correct. The lack of dtrace is 100% nixpkgs' fault *and not only that, but it's highly fixable* (I have too much on my plate and can't take https://github.com/NixOS/nixpkgs/pull/392918 over the finish line myself but it's not hard to finish).

Also, I believe the USDTs will compile correctly if you're not building it in a nix derivation e.g. with cargo install! Just not with the version of cargo-nextest itself from nixpkgs.
