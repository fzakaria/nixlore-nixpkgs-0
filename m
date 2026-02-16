From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qobuz-player: init at 0.7.1
Date: Mon, 16 Feb 2026 15:38:02 +0000
Message-ID: <488148.c3909137215@nixpkgs.nixlore.dev>
In-Reply-To: <488148@nixpkgs.nixlore.dev>
References: <488148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488148#issuecomment-3909137215
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [f505426](https://github.com/NixOS/nixpkgs/commit/f50542642ea29b70d60c553402e1dc7792313324) doesnt contain `versionCheckHook`
> 
> Correct. Is there any document making versionCheckHook a requirement or making it a best-practice? I'm maintaining a couple of other packages and it's the first time people mention it in a review. So I'm confused.

It looks like many of the packages you maintain are libraries, firmware tools, or services that probably don't have a version flag to check. If they do, it may not have been immediately obvious and would have been overlooked by a reviewer. Here, it is obvious that this is versioned.

Wrt docs: https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#the-check-phase-ssec-check-phase

You don't include any tests here, so we need a way to test the functionality of the binary, at least in a rudimentary way.

Its also a de facto standard at this point:
```
nixpkgs on  master [!?] ❯ rg -l versionCheckHook  | wc -l
    1362
```
