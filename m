From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test driver documentation regressed on machine type specific args
Date: Fri, 28 Aug 2026 18:10:45 +0000
Message-ID: <554658.c5456079171@nixpkgs.nixlore.dev>
In-Reply-To: <554658@nixpkgs.nixlore.dev>
References: <554658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554658#issuecomment-5456079171
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Inconsistent optional arguments do create a substitution problem when they are used, though. You're correct that what we currently do works, but I do stand by my point that it's surprising

AFAIK this only applies downwards an inheritance tree, not upwards. The reason is that you can't substitute an instance with an instance of its parent if you're using a new method introduced by the child.

Nonetheless, I think you do have a point here since it's not as clear what class your looking at in VM tests.

So I think I agree with you, we should

* Introduce separate methods and deprecate the usage of `allow_reboot` (e.g. by accepting `*args,**kwargs` and raising a warning if `len(args)>0 or kwargs!={}`).
* We can close this issue by stating that we don't document deprecated APis ;-)

@Zocker1999NET would you mind filing a PR for that?
