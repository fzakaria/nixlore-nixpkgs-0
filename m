From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Wed, 05 Aug 2026 21:52:01 +0000
Message-ID: <524904.c5197809546@nixpkgs.nixlore.dev>
In-Reply-To: <524904@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#issuecomment-5197809546
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my branch to latest staging (as of about six hours ago) and added a test that `ssh <user>@localhost` can tell the difference between an account that's expired and an account that's active.  In the process I tripped over several issues which I think should be addressed separately:

1. userborn doesn't seem to support `users.users.<name>.expires` at all.
2. The access permissions on `/etc/shadow` differ depending on whether it's created by userborn or by the legacy `make-users-groups.pl`.  userborn installs it mode 000 owner root:root, make-users-groups installs it mode 640 owner root:shadow.  If it were *consistently* created mode 640 root:shadow and kept that way by , then the unix_chkpwd wrapper would only need to be setgid shadow, not setcap `cap_dac_read_search`.
3. I _thought_ that sshd needed unix_chkpwd to be an intrinsically privileged binary, but having written an automated test based on that assumption, I tried to verify that the test _fails_ when unix_chkpwd _isn't_ intrinsically privileged ... and it turns out it _doesn't._  sshd can't log anyone in if `/run/wrappers/bin/unix_chkpwd` _doesn't exist at all_, but if it is an ordinary executable (mode 0755 and no file capabilities), ssh-based logins work fine.  Now I'm wondering what, if anything, _does_ need it to be intrinsically privileged.  Does anyone know?
