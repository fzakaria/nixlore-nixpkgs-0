From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30-small: init at 30.2
Date: Thu, 13 Nov 2025 22:49:12 +0000
Message-ID: <460970.c3530047869@nixpkgs.nixlore.dev>
In-Reply-To: <460970@nixpkgs.nixlore.dev>
References: <460970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460970#issuecomment-3530047869
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Regarding inclusion of this variant into nixpkgs in and of itself:**

Re @AndersonTorres 
> My argument was/is "you can keep this locally". I see no need to keep a stripped down software in the Hydra cache.
> 
> Further, a truly small Emacs requires "patching" Emacs itself, especially by deleting many if not all Emacs Lisp packages bundled with it - from cedet and use-package to org and eglot.

Re @jian-lin 
> I do not think emacs-small meets the new package requirement, especially the 3rd point "How realistic is it that it will be used by other people?".

The niche that `emacs-small` would serve are users who want to introduce Emacs into their systems with as few added dependencies as possible. For example, users who want to use Emacs on hardware where storage size is a concern. It also would serve users on platforms where it may be the case that the pre-existing emacs variants have incompatible dependencies that aren't buildable on the system for whatever reason. Another use case could be on live isos on TTY where the user wants to use Emacs to navigate the running system but doesn't want to spend the unnecessary bandwith on unneeded dependencies or wants to build an ISO but wants to make it as small as possible.

Also nix-emacs-ci could easily incorporate this drv into their project. I'm presuming they had to build their own Emacs derivations because nixpkgs had not offered this type of variant before. 

If `emacs-small` does serve that niche, then I don't see why it shouldn't be substituted by nixpkgs, this derivation isn't trivial enough that it can be invoked on CLI and building Emacs, even a very stripped down version, would not always be convenient to do especially on the types of hardware where storage size is a concern.

The difference between `emacs-small` here and a hypothetical  `emacs-no-native-comp` is that `emacs-small` removes everything not explicitly required. It's meant to act as the "least-means" emacs.  It's not really meant to be opinionated in the sense we drop first party packages like org-mode or eglot since those are part of the base GNU Emacs distribution.

I also don't believe it would be a maintenance burden because emacs builds features based on whether they are present or not, so the `overrideAttrs` should be able to override any additional package arguments given in the future. 

**Regarding a future proposal where this is the general builder.**

The way Guix does emacs packages is by only offering the byte-compiled packages (no native compiled elisp `.eln`). As far as I'm aware, byte-compilation doesn't conditionally fail if a feature is not present. Though I may be coming at this incorrectly.

However, in any case, I see now that since we want to use native compilation that `emacs-small` can't replace that. So I'm dropping that future proposal. I'm not 100% sure if that would affect users wrapping emacs-small with Nix emacs packages though. 

---
I'm setting this as a draft as I think I can improve the implementation further and also I want to listen to more discussion about this. I personally use `emacs-small` so you can count me in as "1 of 5" needed (that's a joke)

> BTW, you do not introduce "emacs-small". You introduce "emacs30-small". I guess you forget to add an "alias" for it emacs-small = emacs30-small;.

Will fix this is the next revision. Thank you.
