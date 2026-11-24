From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: fix build on darwin
Date: Tue, 24 Nov 2026 19:36:36 +0000
Message-ID: <592677.c7142341341@nixpkgs.nixlore.dev>
In-Reply-To: <592677@nixpkgs.nixlore.dev>
References: <592677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592677#issuecomment-7142341341
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@iedame](https://github.com/iedame): What changed in the nixpkgs-review setups for aarch64-darwin between the first run (failed) and the 2nd run (passed)?

I went through the older PRs and it seems gha runners with `sandbox = true` or `relaxed` always failed for this package due to the gradle IPv4 setting. I fixed it in this PR, so it finished the build correctly but failed on `versionCheckHook` (empty). I am unable to reproduce that, so it seems like a gha runner issue with gradle + sandbox.

Edit: I found out the reason, it needed a HOME or else it segfaults, unrelated to the sandbox.

The 2nd run is on a baremetal darwin builder with `sandbox = relaxed`, it works as expected.

I will run nixpkgs-review-gha a 3rd time using sandbox = false, just in case. But it should build correctly on sandbox now.
