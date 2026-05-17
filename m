From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: enable assembly for aarch64-darwin
Date: Sun, 17 May 2026 02:57:53 +0000
Message-ID: <521132.c4468998115@nixpkgs.nixlore.dev>
In-Reply-To: <521132@nixpkgs.nixlore.dev>
References: <521132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521132#issuecomment-4468998115
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to be careful about the note on release 6.2.1 from [the homepage](https://gmplib.org/):
>
> > While we added support for Apple's new Arm based computers, our support has a problem. The problem is that Apple reserves CPU register x18, but GMP's mpn/arm64 assembly code uses that register. While GMP runs fine in our tests, we expect things to go awry in some execution situation. (Apple has not been kind enough to specify how they use x18. Therefore, we don't know what the consequences of using x18 might be.)
>
> They don't address Apple Silicon again in the v6.3.0 notes. I'm not qualified to do a review, but in the name of stability for the many, many packages depending on `gmp`, have you tested this beyond the tests provided in the package?

Thanks for the note. I have not done additional testing, but I did find the following changelog entry between the 6.2.1 and 6.3.0 releases:

> 2020-11-29  Torbjörn Granlund  <tg@gmplib.org>
> 	* mpn/arm64: Avoid the x18 register since it is reserved on Darwin.

I also searched the 6.3.0 codebase and could not find any remaining usage of the x18 register, so it appears this was already addressed upstream in 6.3.0.
