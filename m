From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Fri, 09 Oct 2026 20:37:27 +0000
Message-ID: <572185.c6088845960@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6088845960
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mark it as `# nixpkgs-update: no auto update`

Which only works if `meta.position` is set correctly. There are other good reasons to make sure `meta.position` gets set, but it's easy to miss (and many packages miss it). An inherited `updateGroup` covers all such cases.

> or explicitly remove `passthru.updateScript`, which causes them to be updated in sync by definition.

But also makes it so that running `update.nix` on that package fails. Kind of a suboptimal solution, and again, is easy to miss.

`updateGroup` is more elegant than both and requires less maintainer intervention to do the right thing.

> what the PR title should be in such an instance

This doesn't seem like a hard problem; it doesn't have to be perfect. `somepackage (and others): 1.2 -> 1.2.1` would probably be easy to do. Integrating support for the `commit` feature (https://github.com/NixOS/nixpkgs-update/issues/563) might make it easier; it's on my roadmap.
