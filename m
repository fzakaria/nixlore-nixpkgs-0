From: "sunshowers" <sunshowers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Wed, 29 Oct 2025 07:52:22 +0000
Message-ID: <456256.c3460239144@nixpkgs.nixlore.dev>
In-Reply-To: <456256@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#issuecomment-3460239144
X-GitHub-Login: sunshowers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, so one challenge is that I'd definitely want to have DTrace (USDT) turned on by default, so that `cargo install --locked cargo-nextest` works as expected.

* Cargo doesn't have a way to say "all default features except for a certain subset" (I believe this kind of negative feature support is a desire, but it hasn't been implemented yet)
* There's a `default-no-update` feature, which disables updates and I guess y'all use already. But it wouldn't be right to put this there.
* So I'd have to add a `default-no-update-and-usdt` feature for this case.
* From a UX perspective it also is a bit unfortunate that users who install nextest from Nix won't get the USDT support, which is one of those things that you don't know you need until you do. We'll have to communicate in our docs that some builds of nextest don't have USDT support. (We'll also want to add this info to `cargo nextest --version`.)

Do y'all have a sense for how involved it would be to add nix-darwin support for USDT instead? Otherwise if you'd like to contribute a `default-no-update-and-usdt` feature upstream to avoid maintaining a downstream patch, it would be appreciated.
