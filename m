From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Tue, 02 Sep 2025 01:00:01 +0000
Message-ID: <437085.c3243484834@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3243484834
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A GitHub handle is not required to ping maintainers.
> 
> In theory it is not. In practice it is, because at the scale we're operating we can't ping maintainers manually and we don't have automation for anything else.
>

This is hardly a surprise as long as every PR which implements GitHub-related logic gets merged and every PR which would head for more forge-independent solutions gets closed. We can change this situation every day.

> > I was able to ping maintainers easily by e-mail
> 
> To implement maintainer pings by email, we need to:
> 
>     * not send these from within GitHub Actions, I'm sure neither GHA likes that, nor the receiving side does. I sure don't want to have the NixOS org accidentally be classified as sending spam.
> 
>     * implement a mechanism for email verification first. When an email address is added to a PR, it needs to be _verified to belong to the user submitting it_ first. Otherwise we risk sending spam to users who didn't actually sign up for that. Or we risk sending to wrong addresses and the email never making it to the user.
> 
>

I don't think FUD will do us any good here. It's the responsibility of the maintainers to keep their maintainer entry up to date, and to ensure that the contact methods given there are reachable. When sending mail to entries in `maintainer-list.nix` in good faith, the risk should be negligible. Should there be persistent bounces or even complaints, this would obviously be a reason to flag or delete the corresponding e-mail entry. AFAIK, something similar was done when contacting SC voters.

Personally, I use e-mail as the primary pinging methods when posting issues. I never received a complaint, nor has my hoster contacted me about any.

> This is actually quite a non-trivial system to implement, especially considering how the email address verification state should be stored. I can imagine some kinds of solutions that would require some kind of cryptographic signature, only sent via email, which can then be stored in git. Or.. we'd need to store that verification state in a separate database. Oh, wait, now we're starting to roll our own identity provider.
>

Of course we could also build more sophisticated verification. I think this should be opt-in, considering that it's the responsibility of the maintainers if they want to be contacted by e-mail.

Before implementing anything new, maybe the NixOS discourse can help. With consent given there, it should be no problem to use it for verification of e-mail addresses before sending. Or we finally add discourse handles to `maintainer-list.nix`...

> We already have one, though: It's GitHub. GitHub does _exactly_ that for us. It verifies email addresses and allows us to securely send to them.
> 
> It's entirely unreasonable to request building such a system to be able to ping 3 out of 4583 maintainers. It is much more reasonable to require that everyone supports the _primary notification channel_.
>

Monoculture also means having a single point of failure. And, speaking for me, GitHub has repeatedly proven unreliable for me, so I want to give a notification channel over which I have enough control to make sure it will work properly.

I'm not sure who "requested building such a system". For me, it would fully suffice if PRs heading to build a more sovereign system wouldn't be closed so often.

> > As of 2025, reducing sovereignty seems rather anachronistic, and will in fact make it harder to migrate off.
> 
> As I said above, this will not make it any harder to migrate off in practice.
>

I disagree. The assumption is based on one specific migration scenario, which might not even be realistic.

> Also note: I _do_ share you concern about sovereignty and would _love_ to see us move off of GitHub in general. I have actually worked _towards_ better support for that in the last couple of months as well: You can run `nix-build ci` in your local nixpkgs checkout and get almost all of the tests that CI runs locally now as well. I intend to do more, too - my vision is to have CI split into two separate parts, where one is forge independent and the other is GitHub specific. This would allow us to "just" replace the specific part on a move, but keep all the forge independent stuff.
>

That's great to hear.

> But there will always be forge specific code for CI, no matter which platform we are using. And I'm not shy to _use_ that either to give us the best integration with the platform we are _currently using_ that we can have. This platform is currently GitHub, that's a fact. And notifications _are_ a core feature of whatever platform we use.

I can't fully agree here, either. IMHO, notifications are even more central to a resilient system than any forge it may use. In the (hopefully unlikely) case that the forge fails for a longer time, I think any users should, for each component, still be able to contact a person that's familiar with it (the maintainer). It's fine if there is also GitHub, but this doesn't make the rest obsolete, and it doesn't justify to restrict other communication methods more and more.
