From: "cheerfulScumbag" <cheerfulScumbag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_lqx: reintroduce at 7.1.4
Date: Sat, 25 Jul 2026 18:07:36 +0000
Message-ID: <545006.c5079736895@nixpkgs.nixlore.dev>
In-Reply-To: <545006@nixpkgs.nixlore.dev>
References: <545006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545006#issuecomment-5079736895
X-GitHub-Login: cheerfulScumbag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both for the review. I understand the downstream-kernel policy documented in `pkgs/top-level/linux-kernels.nix` and clarified in #331799. I am not asking to reverse that policy generally, but I would like to ask whether the kernel team would consider a narrow restoration exception for `linux_lqx`.

Liquorix was present in Nixpkgs from #107148 in December 2020 until its removal in #499218 in March 2026. The stated reason for removal was concrete: updates and supported-release backports were not being maintained at the standard expected for a kernel package. That removal discussion also made clear that retaining it would require a strong commitment from an active maintainer. This proposal is intended to address that exact failure rather than merely restore the old maintenance arrangement.

I am willing to make the following public maintenance commitment:

- review Liquorix releases and Nixpkgs build status at least weekly;
- acknowledge reported breakage within seven days;
- prepare eligible updates and supported-release backports promptly, including using the workflow's manual release-branch support;
- proactively seek a hand-off or removal if I can no longer sustain that cadence.

The implementation is deliberately scoped to reduce the burden on the kernel team: it supports only `x86_64-linux`; it has a deterministic release updater and a configuration-drift hard stop; and updates are gated by updater tests, strict evaluation, config generation, a full kernel build, a NixOS VM boot test, and a representative external-module matrix. The companion automation only prepares draft candidates. It never merges or applies AI-suggested patches, and I remain responsible for reviewing, understanding, testing, and responding to every submitted change.

The current PR has passed Nixpkgs CI, ofborg evaluation and its `x86_64-linux` build, as well as the broader local validation described in the PR body.

If the policy is absolute and no restoration exception is possible, I will respect that decision and maintain Liquorix as an external Nix flake instead. If an exception is acceptable, I will immediately update the description to the standard template, put the maintainer-list change in its own commit, and correct the automation-assistance disclosures in the commits and PR description.

Would the kernel team be willing to accept this as a narrow exception, or should I proceed with the external flake route?
