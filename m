From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nscd: DNS leaks through namespaces
Date: Sun, 27 Jul 2025 10:50:00 +0000
Message-ID: <428554.c3124303812@nixpkgs.nixlore.dev>
In-Reply-To: <428554@nixpkgs.nixlore.dev>
References: <428554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428554#issuecomment-3124303812
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are you proposing to do here?

Changing nsncd to use `SO_PEERPIDFD` to determine the client pidfd, and then entering its network namespace just for doing that lookup?

That'd be something that'd need to be added into nsncd, it's nothing nixpkgs should do downstream only. So it makes sense to discuss [upstream](https://github.com/twosigma/nsncd/).
