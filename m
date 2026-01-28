From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix pkgsStatic on aarch64-darwin
Date: Wed, 28 Jan 2026 09:13:58 +0000
Message-ID: <484571.c3810000242@nixpkgs.nixlore.dev>
In-Reply-To: <484571@nixpkgs.nixlore.dev>
References: <484571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484571#issuecomment-3810000242
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No clue why this was fine for `x86_64-linux`, but on `aarch64-darwin`,

It works for x86_64-linux, because the triple is not the same there - pkgsStatic uses musl, not glibc. You can get the same failure modes on x86_64-linux for `pkgsMusl.pkgsStatic`, which does musl native -> musl static cross.
