From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstPackages: 2025/09/22 -> 2025/11/20
Date: Mon, 24 Nov 2025 10:03:53 +0000
Message-ID: <463517.c3569883870@nixpkgs.nixlore.dev>
In-Reply-To: <463517@nixpkgs.nixlore.dev>
References: <463517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463517#issuecomment-3569883870
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I was made aware of this PR via Matrix while randomly discussing with someone in private. Believe it or not, I have not received **any notification** on GitHub about this… which is weird, and it might send the wrong signal.

Anyway, it looks like I messed up this PR and I apologise for the extra work. I also thank you all for noticing it and for the prompt revert.

> Asleep at the wheel?!

I must have been, yeah… I was indeed driving back home at that time. I don’t really remember under which circumstances this happened.

Anyway, I’ll try to create a better PR tonight after work (done here: https://github.com/NixOS/nixpkgs/pull/464565), hopefully with a fresher and clearer state of mind.

**Edit**: I would like to keep my commit bit, but if you decide to remove it, I accept the blame and will do everything needed to earn it back. For context, I have contributed roughly ~900 PRs to `nixpkgs` over the years, and around ~30 of them have been reverted (_this is a rough estimate, depending on how GitHub interprets the search queries_). That does not make me perfect (I’m sorry, I’m just human!), but I don’t believe it qualifies as “reckless” either, especially given the sheer size and complexity of the project. Mistakes do happen and I always fix them as soon as they are reported (_and when GitHub notifications work!_).

And honestly, mistakes tend to happen to people who contribute; they rarely happen to people who do nothing. That does not justify errors, but it does put them into perspective.

That said, I am absolutely open to improving my workflow for the greater good of the project and the collaboration with other “co-workers”.

**Edit bis**: I have found how the issue happened. Here’s what I did to make the PR:
   
```
cd nixpkgs
jj new master
./maintainers/scripts/update-typst-packages.py
jj commit -m "typstPackages: 2025/09/22 -> 2025/11/20" -i
jj git push --change @- --remote drupol
```
   
The problem is on the 4th line: the update script generates the file path at the project root instead of `pkgs/by-name/ty/typst/typst-packages-from-universe.toml`. My mistake was that I assumed the file would already be in the correct location. This does not excuse the error, but at least I now understand clearly how it happened.
