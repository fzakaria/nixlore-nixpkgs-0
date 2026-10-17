From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: default UsePAM to null when PAM isn't built-in
Date: Sat, 17 Oct 2026 07:17:35 +0000
Message-ID: <570978.c6231116070@nixpkgs.nixlore.dev>
In-Reply-To: <570978@nixpkgs.nixlore.dev>
References: <570978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570978#issuecomment-6231116070
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like it! But I do worry about a subtle case.

Last time I tried OpenSSH without PAM, I lost SSH access, since OpenSSH only allowed login if the user had a password, even if I was doing pubkey authentication. Alas, my root user had no password set, so I couldn't SSH in!

This PR handles this case, since it sets UsePAM=true if the package has withPAM.

However, if anyone out there is using NixOS's SSH module but with their own build of OpenSSH (e.g
 building from HEAD?), could this accidentally remove UsePAM from their config, and thus risk locking them out?

I think the average NixOS module wouldn't worry about this, but for OpenSSH we should err towards caution. 

Itd be great if this PR also added a test to cover this case somehow. (And if someone else also thought about unusual ways this might lock out existing installations.)
