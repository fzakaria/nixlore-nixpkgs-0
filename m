From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 21 Oct 2026 06:29:05 +0000
Message-ID: <547171.r5595184723@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#pullrequestreview-5595184723
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for working on this! I finally got around having a look at it.

## Stabilization Roadmap

I think this project is missing a plan on how it gets stabilized.

If I'm not mistaken this is currently in a POC state with nobody using it. There is no usable backend code and it is hidden behind a nixpkgs PR branch. Naturally, as there hasn't been any exposure to real use cases, there will be many issues with it and once this is in nixpkgs upstream, fixing the issues just creates unnecessary churn and maybe even prevent it from becoming as good as it could, since contributors might be reluctant on breaking backwards compat.

I would suggest to put this into a separate repo, add a usable backend, and let people use is as a dependency to their nix projects, then iterate and fix all the issues, and once it is mature enough, merge it into nixpkgs.

There have been so many surprises when we developed vars in clan-core, which only came up once the feature was used in real projects, and I think the same will happen to this implementation as well. Putting it into nixpkgs already will inevitably make a lot of people depend on it too soon, which will make it hard to change it in meaningful ways.

This is my most important point here. Everything else that follows is not that relevant until this is answered.

The rest of my review is mostly about high level issues. I haven't scrutinized every implementation detail, because I don't think this is the most useful thing to do here right now. I believe getting some exposure to real users would be much more effective in gaining confidence in this project than having a bunch of developers approving code that has never been used.

## Testing and Type checking

The python code has no unit tests. Even if the code is not that large, this is a bad practice as the code will grow in the future and this situation invites people to add more untested code to it. Untested code is usually written in a hard-to-test style which is hard to fix later.

Some types are partially wrong. -> Setup a type checker that actually runs in CI.

optimally this code would survive a ruff and mypy check.
currently mypy reports 82 errors in 6 files

## Unsafe example code

Large parts of the code added here seems to be unsafe example code that should not be used, yet it is exposed under a location under `modulesPath` that can easily be imported. I suggest moving all example code under `nixos/tests/nixos-secrets` and mention this in the docs. This would clearly underlines the intent that it should not be used.

## Blind spots

This section is about known problems of the original vars implementation in clan-core, which are ignored by the implementation of this PR.

I'm aware that this PRs implementation intentionally wants to be lean and doesn't yet have the feature set that would trigger some of these issues, but still it is worthwhile mentioning them, because they will re-appear as soon as more features are added, if ignored by the fundamental architecture.

### Performance Issues

In short, the way vars were implemented in clan-core introduced a significant performance issue, because deploying one machine required evaluating all generators of all other machines. Since generators can depend on any other nixos option or packages, the worst case of this scenario is having to evaluate all `toplevel`'s of all machines whenever deploying any machine.

The source of all evil is a `secret sharing` feature that this PR's implementation doesn't have yet, but since this is a highly needed feature for any infrastructure with more than one machine it will inevitably be added sooner or later. Therefore this implementation should have at least a viable plan on how this can be added without re-introducing the performance bottleneck of clan vars.

Example of shared vars:
You have multiple CI builders that all need the same API key to push to some cache. The key is the same across all machines. You do not want to re-generate or re prompt it for each individual machine.

Example of shared vars with dependents:
You have multiple machines within the same VPN. Your VPN has a network ID which is shared across all machines. You only want to generate it once for all machines. If you ever change your network ID, all machines have to re-roll their keys (their generators depend on that shared network ID file).

The problem we have in clan with this is the following: Whenever a shared secret gets re-generated, we need to invalidate all dependant secrets of all machines, therefore we must know the graph of the dependents across all machines at once, which required us to evaluate all secrets across all machines on every single deployment.

### Evaluation feedback cycles

In clan vars, we made it so that non-secret (eg. public) generated files became part of the repository and they could be read inside the nixos evaluation itself.

This allowed to create evaluation feedback cycles, where the properties or even existence of one generated file can be influenced by the existence of another generated file. This means a single evaluation of generators cannot guarantee you to know the whole final graph of of generators.

While this sounds like an edge case. It happened to use in practice many times over by accident to create these loops. Those usually surface as one of the following hard to debug defects:
- generating vars crashes, because the evaluation of a generator depends on a another generated file that doesn't exist yet
- generating all vars requires multiple (unknown amount of) rounds of vars evaluation and generation, because each generation leads to new vars being activated in the next evaluation.

This is pretty bad. We tried to prevent this by adding some mitigations, but those were quite expensive in terms of compute and potentially not reliable.

The best would be to explicitly discourage reading vars back into the nixos config. Backends should be discouraged to support reading back any generated state during evaluation time, to prevent these loops from happening.

## Some minor notes I took while reading
- what is `store` in `secrets.store.<secret> = ` (unclear at the point in the docs where it first appears)
- spelling and grammar mistakes (maybe pipe everything through an LLM to fix those)
- `config` is written instead of `config.nix` in a bunch of examples
- `--set user=manual`: why is `manual` a file or directory, why not prompt the user?
