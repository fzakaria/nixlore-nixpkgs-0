From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Fri, 15 May 2026 08:11:12 +0000
Message-ID: <510420.c4458137429@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4458137429
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs core team has reviewed this and agreed on the following response.

Anyone is welcome to contribute to any package, and maintainership isn’t ownership, but we do generally give reasonable deference to maintainer decisions when they do not cause major problems, go against general practices, or impact the rest of Nixpkgs; otherwise we risk responsibility without authority making the task thankless and untenable. Our [written policy](https://github.com/NixOS/nixpkgs/tree/master/maintainers#definition-and-role-of-the-maintainer) on package maintainership doesn’t always fully line up with social reality, but is clear on the general principle of allowing maintainers to make judgement calls to enable their work, in line with the community value of [distributing decision‐making widely](https://nixos.org/governance/#community-values-decisionmaking).

We don’t think it’s an appropriate use of commit privileges to self‐merge a PR before engaging with objections from multiple maintainers, at least in the absence of urgent extenuating circumstances. While we encourage prompt reverts for high‐impact changes that cause regressions or lack consensus, it is important to exercise appropriate discretion in doing so. There are other cases where self‐merges are accepted (e.g. fixes for severe security vulnerabilities or channel blockers, solo package maintenance), but they should still be avoided when in doubt, and they are definitely not an appropriate means of dispute resolution. It is also not appropriate to [“revert war”](https://en.wiktionary.org/wiki/revert_war) over a PR closure. If civil discussion of a technical or social dispute has become intractable, it can be escalated to the Nixpkgs core team or moderation.

While it’s understandable that someone might want to take up maintenance of a package they rely on after running into an issue with it, prospective maintainers should show the ability to collaborate on a package, and volunteering doesn’t offset objections from existing maintainers.

We understand that running into issues with your system is frustrating and that disputes can spiral into heated interactions, but there was no need for a PR over a deprecation warning to end up like this or for the argument about the change to spill over into another PR, and we encourage @ncfavier to be conservative with self‐merges and bypassing feedback going forward.

In this specific case, we do not think an introduction of a deprecation warning on the unstable branch can reasonably be considered a breaking change, let alone one high‐impact enough to warrant self‐merge or overriding maintainer consensus. Warnings are there precisely to help people prepare for upcoming changes without breaking their configurations. Users can choose to configure abort-on-warn, but in doing so, opt in to responsibility for promptly responding to upcoming deprecations in advance. (We should avoid introducing warnings on stable branches unless necessary, though.)

Not every deprecation or removal in Nixpkgs comes with a direct replacement – we remove many packages entirely every release – so while it is desirable for there to be good alternatives, it’s not a hard requirement for a deprecation process, and it’s expected that upgrading a system on the unstable branch may require intervention. While feedback should of course be taken into account, we are inclined to give active maintainers deference on these calls.

In this case, some alternatives are listed in the warning message, and we do not feel that a perhaps insufficiently detailed warning is the difference between a change being breaking or not, or sufficient to warrant a revert. In cases where a shell alias or modifying a desktop entry are insufficient, it may not be maximally convenient to override postInstall or create a wrapper derivation that links or copies unchanged files, but this is already necessary for many packages in Nixpkgs, and in general overrides come with [weaker stability guarantees and lower expectations of support](https://nixos.org/manual/nixpkgs/stable/#sec-pkg-override).

More generic future work to enable convenient wrapping of packages without rebuilds seems generally valuable and we’d welcome it as an outcome here, but as there’s not an expectation that every Nixpkgs package has an override interface to provide arbitrary wrapper arguments, we don’t think it makes sense to mandate that maintainers keep support for it against their judgement, especially if it would impede refactoring and migration work; we’ll defer to the opinion of the package maintainers on this PR.
