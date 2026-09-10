From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.3 -> 16.0.4; forgejo-lts: 15.0.7 -> 15.0.8
Date: Thu, 10 Sep 2026 15:27:34 +0000
Message-ID: <561910.c5621163042@nixpkgs.nixlore.dev>
In-Reply-To: <561910@nixpkgs.nixlore.dev>
References: <561910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561910#issuecomment-5621163042
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests spin up 6 VMs, with a hardcoded limit of 5 minutes to boot. Even my 16 core, 32GB, VM on my M5 Mac with nested virtualization, it's not fast enough to run them all at once. I just ran `forgejo.tests.sqlite3` by itself and got pretty far but even still there was a timing issue later in the tests that caused them to fail.

I'm skeptical you could run these tests without being on baremetal aarch64-linux. Even then, it would need to be powerful enough to run all 6 VMs at once.

Looking back at some of the previous PRs, only @emilylange has run these on aarch64-linux.

We could consider porting them to container tests, dropping some (do we really need to test all three databases?), or accepting that most people won't be able to test aarch64-linux.
