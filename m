From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: RFC: change `Machine.systemctl` to use `Machine.succeed`
Date: Mon, 05 Oct 2026 08:53:53 +0000
Message-ID: <440661.c5991237796@nixpkgs.nixlore.dev>
In-Reply-To: <440661@nixpkgs.nixlore.dev>
References: <440661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440661#issuecomment-5991237796
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think this is good.
For 99% of users it makes its usage easier and the rest can still catch a potential exception. I can imagine that we could even have different exceptions (1. on the level that systemctl doesnt work due to misuse or anything and 2. on the level that systemd reports an error at a higher level if that is ever the case), which would be a clear upgrade to what we have right now - but i would wait for this to ever be needed while we simply stick to the proposed simpler usage for now.

If we add a `allow_failure` flag, downstream users who use this right now would have to change their code to use it - same amount of work as wrappign their calls into a try block. I think we're breaking anyway and try-blocks are acceptable as argued in the first paragraph.
