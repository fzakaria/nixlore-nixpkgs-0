From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix libffi error in cross-compiler build
Date: Thu, 19 Mar 2026 22:09:38 +0000
Message-ID: <501439.r3978260938@nixpkgs.nixlore.dev>
In-Reply-To: <501439@nixpkgs.nixlore.dev>
References: <501439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501439#pullrequestreview-3978260938
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good solution as we should try to avoid vendored dependencies.

This problem cropped up a few times already in the past. As I remember, one approach always was not to pass the `--with…=` flags since the cc wrapper is able to sort out the different platforms usually.

Of course, then it is necessary to manually add the required paths to the package db after installation.
