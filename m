From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Wed, 27 Aug 2025 06:57:46 +0000
Message-ID: <437085.c3227001672@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3227001672
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A GitHub handle is not required to ping maintainers.

In theory it is not. In practice it is, because at the scale we're operating we can't ping maintainers manually and we don't have automation for anything else.

> I was able to ping maintainers easily by e-mail

To implement maintainer pings by email, we need to:
- not send these from within GitHub Actions, I'm sure neither GHA likes that, nor the receiving side does. I sure don't want to have the NixOS org accidentally be classified as sending spam.
- implement a mechanism for email verification first. When an email address is added to a PR, it needs to be *verified to belong to the user submitting it* first. Otherwise we risk sending spam to users who didn't actually sign up for that. Or we risk sending to wrong addresses and the email never making it to the user.

This is actually quite a non-trivial system to implement, especially considering how the email address verification state should be stored. I can imagine some kinds of solutions that would require some kind of cryptographic signature, only sent via email, which can then be stored in git. Or.. we'd need to store that verification state in a separate database. Oh, wait, now we're starting to roll our own identity provider.

We already have one, though: It's GitHub. GitHub does *exactly* that for us. It verifies email addresses and allows us to securely send to them.

It's entirely unreasonable to request building such a system to be able to ping 3 out of 4583 maintainers. It is much more reasonable to require that everyone supports the *primary notification channel*.

> As of 2025, reducing sovereignty seems rather anachronistic, and will in fact make it harder to migrate off.

As I said above, this will not make it any harder to migrate off in practice.

Also note: I *do* share you concern about sovereignty and would *love* to see us move off of GitHub in general. I have actually worked *towards* better support for that in the last couple of months as well: You can run `nix-build ci` in your local nixpkgs checkout and get almost all of the tests that CI runs locally now as well. I intend to do more, too - my vision is to have CI split into two separate parts, where one is forge independent and the other is GitHub specific. This would allow us to "just" replace the specific part on a move, but keep all the forge independent stuff.

But there will always be forge specific code for CI, no matter which platform we are using. And I'm not shy to *use* that either to give us the best integration with the platform we are *currently using* that we can have. This platform is currently GitHub, that's a fact. And notifications *are* a core feature of whatever platform we use.
