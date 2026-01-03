From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: 0.9.9 -> 0.9.10
Date: Sat, 03 Jan 2026 14:13:57 +0000
Message-ID: <476385.c3707081632@nixpkgs.nixlore.dev>
In-Reply-To: <476385@nixpkgs.nixlore.dev>
References: <476385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476385#issuecomment-3707081632
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@patchoulish the reason we're so careful with this is that we rebuild a huge amount of Python packages when this happens as `crytography-vectors`, which uses `uv-build`, is a dependency of `cryptography`.

These rebuilds are triggered despite all that is happening is a bit of file shuffling and wheel building, so a lot of work for not much change.
