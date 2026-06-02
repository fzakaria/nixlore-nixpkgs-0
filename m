From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope: gcc is in closure
Date: Tue, 02 Jun 2026 18:27:25 +0000
Message-ID: <480383.c4605834258@nixpkgs.nixlore.dev>
In-Reply-To: <480383@nixpkgs.nixlore.dev>
References: <480383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480383#issuecomment-4605834258
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of current master (973d9e68535b86ef67bc82e31a0b86d648844fa8), `diffoscope` seems to have `gcc` in its closure through:
- fpc
- ghc
- rpm
- R

But it is true that `diffoscopeMinimal` only has `gcc` in its closure through `rpm`.
More precisely, out of `997.71 MiB` of  `diffoscopeMinimal`'s closure,  `473.05 MiB` are referenced exclusively by `rpm`, which, among other things, depends on `systemd` and `gcc`.
