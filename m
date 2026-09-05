From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: list completion scripts' licenses
Date: Sat, 05 Sep 2026 23:40:08 +0000
Message-ID: <560333.c5555560704@nixpkgs.nixlore.dev>
In-Reply-To: <560333@nixpkgs.nixlore.dev>
References: <560333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560333#issuecomment-5555560704
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you find out this?

I was writing a [BuildStream](https://buildstream.build) element for zsh, and opened both Debian's [`debian/copyright`](https://salsa.debian.org/debian/zsh/-/blob/debian/debian/copyright) and the Nixpkgs derivation for reference, and noticed that they didn't match.

> Do you think maybe we could a `passthru.tests.licenses` test that will verify this?

I don't think that's necessary unless you decide to keep `meta.license = lib.licenses.mit-modern` and delete those files / not install them. Maybe there should be a CI workflow that runs an SBOM generator on Nixpkgs outputs and verifies that the declared licenses are compatible.
