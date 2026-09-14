From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lispy: restore package requirements
Date: Mon, 14 Sep 2026 02:47:37 +0000
Message-ID: <562889.c5658297550@nixpkgs.nixlore.dev>
In-Reply-To: <562889@nixpkgs.nixlore.dev>
References: <562889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562889#issuecomment-5658297550
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe dependencies should be declared in upstream, either the current one or a new actively-maintained fork

For what it's worth, the fork mentioned in https://github.com/abo-abo/lispy/issues/684 (https://github.com/enzuru/lispy/) specifies dependencies the way MELPA now requires (https://github.com/enzuru/lispy/commit/0d002e5887da9a5eb7c2af490f972e6483d5bc04) and although it's not very active it looks alive (they forked 2 years ago, last commit was last week, PRs and issue tracker look healthy).

But we'd need the MELPA recipe to switch to that to automatically get the right deps again (or make it a manual package with manually-specified source and deps...), and https://github.com/melpa/melpa/blob/master/CONTRIBUTING.org says "Forks of the official repository will not be accepted except in extreme circumstances": I'm not sure this situation qualifies (since outside nixpkgs you can still install from the official repository as long as you manually `package-install` the missing dependencies).

@jian-lin do you think it's worth asking the maintainer of that fork to send a PR to update the MELPA repo (maybe you know how the MELPA maintainers dealt with this kind of situation in the past)? (I can do that but since at first glance I'd be asking for something that goes against MELPA's instructions I'd prefer to have an example of them accepting this kind of change first...)
