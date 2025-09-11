From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve-utils: Add attr for fixups on the resholved derivation
Date: Thu, 11 Sep 2025 15:23:45 +0000
Message-ID: <439997.c3281401403@nixpkgs.nixlore.dev>
In-Reply-To: <439997@nixpkgs.nixlore.dev>
References: <439997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439997#issuecomment-3281401403
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the tests on this skipped because they try to use the "package name:" prefix to decide what to try to build and resholve-utils isn't exposed.

I'm not sure if a committer will see fixing that as a necessary step or not. I'm stopping short of recommending you change it, since I think resholve's passthru tests will fail right now anyways (another package updated in nixpkgs is causing a test breakage that I only noticed recently and haven't quite finished working around).

(FWIW: I'd usually work on functionality changes out of tree in the resholve repo and then make a sync PR on my own and deal with finding someone to review/merge. I didn't ask you to move this there since it's currently blocked on the same test failure--but if maintainers here are squeamish about merging this with the tests skipped/breaking and you want to get your part of this closed out, you can open an equivalent PR against resholve and I'll merge that and then sync up with nixpkgs once I sort out the test issue.)
