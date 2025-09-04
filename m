From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 20:57:35 +0000
Message-ID: <437208.c3255637225@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3255637225
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, still haven't caught up with all the convo but from what I'm getting:

- The purpose is to batch any changes that rebuild the nixos tests but at the same time don't cause mass rebuilds of other packages. (Those that cause mass rebuilds go to staging/staging-next, most recurrent change being kernel updates)
- The idea would be to merge that branch alongside merges of kernel updates (so kernel updates would likely go to that branch and then a PR to the main branch) but this doesn't seem to be a point of contention/details can be worked out latter.
- The previous process would require a CI label to indicate that nixos tests would be rebuilt and ideally be part of the CI workflow to help get those changes on that branch.

The main point of contention I'm percieving is more about naming and maintainer experience and avoiding confusion with staging.

RE: -updates, maybe the hidden detail is that it is a merge queue that batches the updates and help stabilization and since this is related to nixos tests + the format for stable releases being {release,staging}-25.05-* a proposal could be:

- `nixos-test-rebuild-batch`
- `release-25.05-nixos-test-rebuild-batch`
- `release-24.11-nixos-test-rebuild-batch`
- etc

Seems like it would be better to have a more verbose name to avoid confusion about the purpose and usage rather than a shorter/concise name + discoverability/usage being driven by CI label + CI check.
