From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Sat, 01 Aug 2026 23:12:38 +0000
Message-ID: <545650.c5153929936@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5153929936
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the commits in https://github.com/sagemath/sage/pull/41879 are trying to work around ECL/Maxima flakiness when creating temporary files (see https://github.com/sagemath/sage/pull/41879#issuecomment-4246723835; there's also https://github.com/sagemath/sage/pull/41879#discussion_r3294934055 but that seems to be unrelated flakiness which is already fixed in ECL 26.5.5), which is what you encountered as well. I'll investigate importing parts of https://github.com/sagemath/sage/pull/41879, but we might want to wait for the PR to be merged upstream first.

The important thing for this PR is that the ECL error happens on x86-64 as well, so there's no need to worry about it here.
