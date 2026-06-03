From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] showtime: drop unreproducible __pycache__ hack
Date: Wed, 03 Jun 2026 20:04:10 +0000
Message-ID: <527677.c4616259391@nixpkgs.nixlore.dev>
In-Reply-To: <527677@nixpkgs.nixlore.dev>
References: <527677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527677#issuecomment-4616259391
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so with this change the pycache files do end up in the packages, but because they're actively built, they exist before `pythonImportsCheck` so they should be reproducible. Cool!

A quick `nix-build --check` indeed shows no unreproducibility anymore.
