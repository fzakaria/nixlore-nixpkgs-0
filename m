From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: guard all cross-module dependencies
Date: Wed, 08 Apr 2026 13:34:29 +0000
Message-ID: <507727.c4206621982@nixpkgs.nixlore.dev>
In-Reply-To: <507727@nixpkgs.nixlore.dev>
References: <507727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507727#issuecomment-4206621982
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your elaborate comment! I did split it, precisely because I anticipated that the combination of the suggested changes, the security-sensitivity and the current state of pam.nix might warrant a bit more discussion! :)

And I am happy going down different avenues to arrive at this goal. I just thought - and think so far - that this might be a useful first step, but we'll see. 

> The right solution in my opinion is to decompose pam.nix such that modules may independently introduce PAM rules. For example, in an ideal world, the same module that defines services.howdy could define the pam_howdy rule, and pam.nix would never reference it.

This would most definitely be the preferable but also the much fore involved solution. I am happy to help if there's a realistic perspective of getting there. But I doubt that such a split would be at odds with this change or even become harder by it, or would it? 

> Unfortunately, doing that in a way that is ergonomic and composable is a Hard Problem to solve. (I'll admit that I could make a lot more progress if I could consistently get reviews on my pam.nix changes.) You can read a bit more about it in [this thread](https://discourse.nixos.org/t/what-do-you-want-from-pam-security-pam-in-nixos/33265), the comments on https://github.com/NixOS/nixpkgs/pull/255547, and the description of https://github.com/NixOS/nixpkgs/pull/420889.

Even after reviewing those, I am not entirely shure I have a good view on the problems. The PR replacing the last remants of "text" seems to be close done (did a review a few hours ago). Are the main remaining challenges the complicated (relative) PAM ordering plus the split between global and service-specific settings per module? Or is there more to tackle before we could split?

> Short of that, pam.nix really does depend on all these other modules. Adding or false everywhere allows some silent breakage that should result in an eval error. (For example, if someone renames an attribute that pam.nix is reading but doesn't realize that pam.nix is reading it, that's a convenient time for an eval error.)  Of all the places we could silently disable behavior because of a refactoring elsewhere in NixOS, something security-related probably isn't the best.

On the one hand, the current entanglement makes it hard to know whether a config will be semantically correct, independently of the of whether it evals as e.g. the issues with gdm-fingerprint and vsftpd rules you fixed in https://github.com/NixOS/nixpkgs/pull/420889 demonstrate.

On the other hand, even if a contributor fails to correctly search for read-sites: The defaults would fail "closed", i.e. no extra rules would be added if an option was undefined. If a rule is mandatory, because e.g. it's absence could mean unauthenticated access, it must not be gated behind "enable" anyway, as that could easily be false.

> My thinking is that for any future maintainer, it will be hard to tell which attributes have a default because of this workaround versus which have a default because it's actually semantically valid for those attributes to be missing. Using a helper would make it explicit so that at some future time when it is no longer needed, the helper can easily be removed.

I am not at all opposed to add an helper, but I am not sure I follow yet: Maybe an example could help? Because in my understanding it's semantically valid for all of the optional PAM modules to be missing; that's the whole point of my PR and trying to untangle NixOS modules. If it wasn't valid, we shouldn't add an "or false" statement. 
So just want to be sure I understand who a helper could help?

---
I am just aiming to move in small, manageable iterations, while still covering the whole tree. That's my current approach here to get things like smaller NixOS evals working without trying to boil the whole ocean and ending up with another stalled PR :innocent:
