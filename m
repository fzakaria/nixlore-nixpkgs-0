From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: make work for bazel_8 and bazel_9
Date: Tue, 27 Oct 2026 08:20:46 +0000
Message-ID: <578925.c6437037786@nixpkgs.nixlore.dev>
In-Reply-To: <578925@nixpkgs.nixlore.dev>
References: <578925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578925#issuecomment-6437037786
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I didn't know about the `bazel_9/build-support` probably because it was not really used yet.

My goal is to get us ready to build things with bazel 8 and 9 as soon as possible with minimal impact on the all the existing builds (bazel 7 keeps working as-is with no changes of the derivation hashes), but simple upgrade path for projects that need it (typically just changing bazel version and hashes)

This slowly becomes urgent as many bazel projects require newer bazel versions already and bazel 7 is to be [EOL'ed soon](https://bazel.build/release#support-matrix).

The backward compatibility for bazel 7 makes buildBazelPackage slightly more 'ugly', but I think this is an ok price to pay for the transition. After we don't have bazel 7 anymore, we should discuss modernization refactoring we should do.
