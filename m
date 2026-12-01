From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 2.0.0-assets -> 2.1.0
Date: Tue, 01 Dec 2026 23:46:20 +0000
Message-ID: <595709.r6142261482@nixpkgs.nixlore.dev>
In-Reply-To: <595709@nixpkgs.nixlore.dev>
References: <595709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595709#pullrequestreview-6142261482
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the PR.

Changes look good.  The recursion limit thing has to do with the new trait solver.  From the comments in the tuwunel code, I get the feeling they're waiting for upstream rustc to improve this somehow.

I tested by building and running nixos tests locally on x86_64.

I also deployed to my aarch64 server, checked that it started fine, and checked that I can send and receive messages in NeoChat on desktop and Element X on Android.

I will say I feel like the build is getting significantly heavier with every release.  I think it took me 10h to compile on aarch64 under binfmt-qemu where it took me only 6h for 2.0 and it used to take 4h back in the early days of 1.X.  We might have to make a tuwunel-small package soon with the just thing sthat are reasonable to test manually and trust upstream to test full tuwunel.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
