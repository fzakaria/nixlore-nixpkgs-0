From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Low-hanging fruit to make everyone's lives easier
Date: Sat, 10 Jan 2026 23:18:12 +0000
Message-ID: <478862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478862
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are concrete ideas/solutions that we already know would meaningfully help to make everyone's lives easier in contributing to Nixpkgs but "someone just needs to do it". Because it's usually a minor annoyance in every instance, nobody really feels compelled to solve it in that moment and forgets about it when they move on to the next thing.

If you feel like working on something of this nature but don't know what, this is intended as an overview to guide your efforts.

Please comment if you have another such idea where a simple piece of tooling that could meaningfully ease a common annoyance.  
(Or just add it here if you have the relevant privilege.)

Please DO NOT add/comment about complex issues where a wholistic approach needs to be taken in order to make any meaningful progress. This is really meant for low-hanging fruit.

### Bit-rotted code

Bit-rotted code causes overhead and friction in many places. It'd be helpful to know which packages nobody cares about so that we can stop caring for them too.

https://github.com/NixOS/rfcs/blob/master/rfcs/0180-broken-package-removal.md (for backlink: https://github.com/NixOS/rfcs/pull/180) defines how such packages should be handled and needs to be implemented.

A meaningful step in this direction would be a script that automatically marks broken packages as such. This would also make the release process easier.  
Basic requirements could be the ability to mark all (by-name?) packages as broken that have built unsuccessfully in the last n hydra evals.

### Notifying maintainers of packages that are about to break

Large changes with tree-wide impact (as are common on staging) frequently break many packages and it's not feasible to figure out all the maintainers by hand in order to give them a heads-up.

It'd be handy to have a script that takes a list of new build failures as compared to master and prepares a comment in which their respective maintainers are `@`-mentioned next to the attribute names.

This would primarily be useful for staging-next but I could see it being useful in some smaller PRs too.  
The list of newly broken packages could be sourced from hydra eval comparisons or nixpkgs-review results.

### Removing a maintainer tree-wide

Maintainers often become inactive and remain listed eventhough they have not contributed in a while. Removing their entry from each of their packages is quite tedious and could be automated.

It'd be handy to have a script that, when given a maintainer attribute name, goes through (a large subset of) the tree and removes their names from the maintainer listings.

There are quite a few complexities involved but a tool which does this for the trivial cases – leaving only the non-trivial cases for manual cleanup – would already be an improvement over the status quo.  
Obviously it'd be great if it could handle a subset of the non-trivial cases too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478862
