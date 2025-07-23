From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 23 Jul 2025 23:09:10 +0000
Message-ID: <426401.c3111041852@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3111041852
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so, it seems that Arrow 20 which broke compilation initially causes issues with our tests when the patch which was merged upstream is applied.
At the same time the bundled Arrow 17 can't work with current Re2 due to its age.
The thing that broke the Arrow 19 build is because Arrow 19 is itself not compatible with Protobuf 30, which is pulled in somewhere along the dependency graph by something else causing linking issues.
However, the patch for Protobuf 30 compat applies cleanly to our Arrow 19, which means we can dump the older version pin and instead use this patch to get Arrow 19 working again.

Well, at least I got Arrow 19 to compile again (including its tests).
I'll open a PR for that patch in a second (#427905).
Meanwhile Ceph itself is still compiling with that Arrow 19, though I'm confident that'll work, since it worked before, and I sure hope Protobuf didn't change anything deeper down.
So I'll kick off the tests after that and keep you posted.

ngl these aged upstream dependencies are a pain, and I guess we have CentOS to thank for that, historically.

FYI: 19.2.3 was tagged last week, we might be seeing a patch release soon-ish.
