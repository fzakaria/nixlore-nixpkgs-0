From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] python3Packages.plover: reference to `python3Packages.plover_5` instead of `python3Packages.plover_4`
Date: Mon, 01 Jun 2026 16:53:09 +0000
Message-ID: <526779.c4594688703@nixpkgs.nixlore.dev>
In-Reply-To: <526779@nixpkgs.nixlore.dev>
References: <526779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526779#issuecomment-4594688703
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware that such change is not fully compatible, but it avoids the risk of `python3Packages.plover_4` being rendered unusable before Nixpkgs 26.05 EOL as it depends on a deprecated `setuptools` feature (`pkg_resources`).
Such feature has been removed in recent versions of `setuptools`.

As Gavin points out in previous discussion https://github.com/NixOS/nixpkgs/pull/517601#issuecomment-4536539063 , we will likely patch `python3Packages.plover_4` and keep it alive in Nixpkgs after the future `setuptools` updates. Still, makes better sense to move to an easier-to-maintain Plover version.
