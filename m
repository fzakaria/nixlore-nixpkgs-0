From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: default UsePAM to null when PAM isn't built-in
Date: Sat, 17 Oct 2026 07:32:15 +0000
Message-ID: <570978.c6231245741@nixpkgs.nixlore.dev>
In-Reply-To: <570978@nixpkgs.nixlore.dev>
References: <570978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570978#issuecomment-6231245741
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another odd case I can think of: a NixOS configuration that initially uses openssh-without-pam that is considering migrating to openssh-with-pam might choose to enable it in package first before enabling UsePAM.

This would seem a reasonable path to an admin who reads sshd_config to see the default UsePAM (off), but they would be surprised to find that merely changing the package was enough for UsePAM to be enabled. 

Again, that's pretty unusual, but for OpenSSH I would like to avoid surprises.

I would hazard a guess that this is why upstream doesn't auto enable UsePAM even when PAM is available.

That said, perhaps there is a surprise that led you to raise this PR? E.g. you tried switching to openssh-without-pam and ran into config related issue? If so, can we somehow add a NixOS assertion to catch this? 

For OpenSSH, I'd much prefer catching config issues at evaluation time, rather than add some behaviour that's sometimes surprising/breaking when deployed.
