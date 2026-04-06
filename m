From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 10.2p1 -> 10.3p1; update to latest gssapi patch
Date: Mon, 06 Apr 2026 07:58:50 +0000
Message-ID: <507169.c4191024549@nixpkgs.nixlore.dev>
In-Reply-To: <507169@nixpkgs.nixlore.dev>
References: <507169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507169#issuecomment-4191024549
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Technically_ this backport could break people connecting to weird SSH implementations, though that is a big "technically." It would probably break things that are at least a decade old and not just normal OpenSSH _and_ that can't rekey, which probably translates to a miniscule number of ancient IoT devices, modems, or pre-6.0 OpenSSH implementations.

I think this has a higher chance of breaking people, though it is also a security fix:

> sshd was not enforcing the PubkeyAcceptedAlgorithms and HostbasedAcceptedAlgorithms directives correctly for ECDSA keys. If any ECDSA algorithm name appeared in either directive, any other ECDSA algorithm would be accepted regardless of whether it appeared in the list. The fix closes that gap.

I guess that means someone could have a P-256 pubkey and configure the server to only accept P-384, and accidentally be able to get in, but this update would lock them out.

So, I'm split about this backport. These situations are both a little contrived.
