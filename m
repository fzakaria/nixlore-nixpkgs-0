From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Tue, 02 Sep 2025 00:52:43 +0000
Message-ID: <437434.c3243477554@nixpkgs.nixlore.dev>
In-Reply-To: <437434@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#issuecomment-3243477554
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just because there were cases where the currently documented process wasn't followed does not mean it's better to extend what's documented. In fact, there are good reasons to assume that the per-package approach is documented this way for good reasons, considering that it seems better suited to the obvious goal of improving package maintenance, or at least getting a more accurate view of which packages are properly maintained:

1. There may be good reasons why maintainer removal criteria are met for one package, while they aren't for other packages of the same maintainer. People often maintain packages they use themselves. Now, if they stop using some of the packages and forget to remove themselves from `meta.maintainers` themselves, it might be justified to remove them through the documented process, but this alone would not indicate any maintenance issue with the other maintained packages.

2. Contributors with limited time might decide to only maintain packages which rarely need changes, e.g. because the upstream source is rather stable. Think `bzip2`. This should be perfectly fine as long as they react when they are needed. The per-maintainer approach can easily lead to the situation where committers mistakenly think the maintainer does not meet maintainer obligations even though the maintained packages just didn't need attention. Removing or replacing maintainers in such contexts is expected to be detrimental for `nixpkgs` quality because the original maintainers can still assumed to have opted for maintenance because they know the maintained package very well.

Switching from a per-package to a per-user process equals a paradigm shift away from "how can we ensure quality in our packages?" towards a "who do we want to be a maintainer?". Such an far-reaching change should involve community consensus, so it would be better to run this through an RFC process if there is sufficient evidence that the change would be beneficial.

However, it's currently not obvious that the change would have any real advantages. The PR also does not state any, it is just built on the observation that there have already been violations of the documented process. It's yet to be shown that the proposed change will also come with advantages. Until then, it may even be considered a disadvantage:

The idea of completely removing a maintainer together with all corresponding references in packages already seems to lead to misguiding incentives. In related PRs, checking whether maintainer obligations have been met sometimes seems to play a minor role. With the help of a script, maintainers are chosen solely based on data from `maintainers/maintainer-list.nix`, which does not include any data related to reaction times to maintainer requests.
