From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: enable assembly for aarch64-darwin
Date: Sun, 17 May 2026 02:28:04 +0000
Message-ID: <521132.c4468928626@nixpkgs.nixlore.dev>
In-Reply-To: <521132@nixpkgs.nixlore.dev>
References: <521132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521132#issuecomment-4468928626
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to be careful about the note on release 6.2.1 from [the homepage](https://gmplib.org/):
> While we added support for Apple's new Arm based computers, our support has a problem. The problem is that Apple reserves CPU register x18, but GMP's mpn/arm64 assembly code uses that register. While GMP runs fine in our tests, we expect things to go awry in some execution situation. (Apple has not been kind enough to specify how they use x18. Therefore, we don't know what the consequences of using x18 might be.)

They don't address Apple Silicon again in the v6.3.0 notes.  I'm not qualified to do a review, but in the name of stability for the many, many packages depending on `gmp`, have you tested this beyond the tests provided in the package?
