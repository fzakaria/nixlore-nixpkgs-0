From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 18:26:29 +0000
Message-ID: <434028.c3240323532@nixpkgs.nixlore.dev>
In-Reply-To: <434028@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#issuecomment-3240323532
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works, but the clippy patch is still needed.
`cargo-clippy` looks up the path to `clippy-driver` using [`current_exe`](https://github.com/rust-lang/rust-clippy/blob/1b21661c41bcfb77f7311b7995ca64e7921d1693/src/main.rs#L98), so it would look up the original clippy-driver and not our wrapper.
