From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: pURL implementation - fix checkMeta
Date: Sun, 19 Oct 2025 12:40:42 +0000
Message-ID: <453291.c3419636641@nixpkgs.nixlore.dev>
In-Reply-To: <453291@nixpkgs.nixlore.dev>
References: <453291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419636641
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > a second approach was highlighted by @dramforever in matrix, this looked odd in the beginning, but maybe this is a better approach. would you feel more comfortable with this?
> 
> This would still not allow me to convert all of `meta` to json for these packages, right?

with the current approach in this PR you can json-ify

> > a second approach was highlighted by @dramforever in matrix, this looked odd in the beginning, but maybe this is a better approach. would you feel more comfortable with this?
> 
> This would still not allow me to convert all of `meta` to json for these packages, right?

no, you are right. but lets summarize to get an overview:


there are 2 cases we hit:
1. tools like nixpkgs-review, which ignore certain meta informations and which are willingly accessing meta even if it might be broken. They need to enable checkMeta=true as well to run into issues, which is turned off by default
2. tools which just want to get listed on search.nixos.org, like cplex, which do not provide a src and which are not buildable. They throw an exception, since the src is not available (needs override)

there are 6 options:
1. go back to previous implementation https://github.com/NixOS/nixpkgs/pull/421125/commits/87977474f1802bb0a5dbc1e5ad60ce7f04624cc7 -1 commit, where we explicitly configure languages which are known to play by the rules. We lose general support with this
2. merge this PR, which enables json-ify according to https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419536561 and which fixes the exotic cases - but is "not so nice". It follows the principles of non-support / use "throw" according to https://github.com/NixOS/nixpkgs/pull/420442
3. go with the proposal https://github.com/NixOS/nixpkgs/pull/453291#issuecomment-3419572081 which does not enables json-ify
4. revert
5. merge https://github.com/NixOS/nixpkgs/pull/453333 which fixes the symptom and lifts the blocker. We can decide about next steps tomorrow. It would give @RossComputerGuy and others the time to decide on next steps
6. feature-toggle the inheritance from drv.src.meta to drv.meta. People using SBOM tools can enable this on purpose. People can still benefit once they find drv.src with their SBOM analysis tool (doing recursive drv analysis from outside of nixpkgs)

my favorite is 2 + 6. "throws" is commonly used on platforms where there is no support, e.g. similar to https://github.com/NixOS/nixpkgs/pull/420442 - tryEval catches this exact scenario

With this in place, we protect against further problems, still fulfill the request to have a general support
