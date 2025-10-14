From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: copy signatures into container
Date: Tue, 14 Oct 2025 22:55:43 +0000
Message-ID: <427694.c3403876907@nixpkgs.nixlore.dev>
In-Reply-To: <427694@nixpkgs.nixlore.dev>
References: <427694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427694#issuecomment-3403876907
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't this be made reproducible by having a list of public keys as an argument, and then *requiring* exactly one signature for each of them?
(iirc they're not salted, so "exactly one" would be equivalent to `>0`, or we could just ignore that and check)

Enforcing this seems like a good idea, because it uncovers any surprises that would otherwise linger.

Another thing is signatures are not available in the sandbox. I assume this runs only for `streamLayeredImage`?

Could you add a NixOS vm test for this feature? We have a bunch in `nixosTests.docker-tools`. You may want to disable the rest while you work on the new test.
