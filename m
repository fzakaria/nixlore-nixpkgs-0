From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.135.2 -> 1.136.0
Date: Sat, 16 Aug 2025 10:51:58 +0000
Message-ID: <433164.c3193580687@nixpkgs.nixlore.dev>
In-Reply-To: <433164@nixpkgs.nixlore.dev>
References: <433164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433164#issuecomment-3193580687
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely a sandboxing issue with the `matrix-synapse-ldap3` plugin's checkPhase. We probably need to disable the 14 failing tests on darwin (or simply `doCheck = isLinux` or `doCheck = !isDarwin`).

(Not sure if the buildPlatform or hostPlatform is more relevant here; e.g. if we were cross-building _from darwin to linux_ or _from linux to darwin_, would we need to disable the tests or not? Maybe that's irrelevant; I think the checkPhase is _always_ skipped when cross-building?)

I ran nixpkgs-review again on this PR, with [`sandbox=relaxed`](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17007274275) and [`sandbox=off`](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17007276038). "relaxed" also failed, but "off" was successful.

I'm struggling to verify if this is an issue on master, [this build](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17007282413) was successful but I think it just fetched cached builds from hydra.

I ran nixpkgs-review on the [last PR to touch matrix-synapse](https://github.com/NixOS/nixpkgs/pull/432878), which [built without issue](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17007368580).

I also ran nixpkgs-review on the [last PR to touch `matrix-synapse-ldap3`](https://github.com/NixOS/nixpkgs/pull/428928) (0.2.2 -> 0.3.0), which _also_ [builds without issue](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17007485189).

Since the last PRs to touch these packages seem to have no build issues, this is either an unrelated issue that's come from somewhere else on master, or this version bump is causing the plugin to try to use the network in its tests.
