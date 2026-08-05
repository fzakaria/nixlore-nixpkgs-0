From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Wed, 05 Aug 2026 14:24:33 +0000
Message-ID: <524904.rc3721372118@nixpkgs.nixlore.dev>
In-Reply-To: <524904.rc3719095249@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev> <524904.rc3719095249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#discussion_r3721372118
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2551,7 +2551,7 @@ in
>  
>      security.wrappers = {
>        unix_chkpwd = {
> -        setuid = true;
> +        capabilities = "cap_dac_read_search,cap_audit_write=ep";
>          owner = "root";
>          group = "root";

> unix_chkpwd(8) is recommending setgid shadow

Having `unix_chkpwd` be setgid shadow won't currently work on NixOS, because NixOS installs `/etc/shadow` with mode bits that mean _only_ processes with `cap_dac_read_search` privilege can read it.  (This may be different on a machine that doesn't have immutable users, I can't conveniently check that.)

```
$ ls -l /etc/passwd /etc/shadow
-rw-r--r-- 1 root root 3589 Aug  3 18:33 /etc/passwd
---------- 1 root root  905 Aug  3 18:33 /etc/shadow
```

To make a setgid-shadow `unix_chkpwd` viable, we would have to install `/etc/shadow` with permissions and ownership `-r(w)-r----- root shadow` instead.  That would be a much larger change, and we'd need to check that _everything_ that touches `/etc/shadow` is compatible with it.  It might well be worth doing, but I'm not volunteering to do the spadework ;-)

> I've tried running some `nixosTests.user-*` and they're passing even with no capabilities nor setuid/setgid.

If I understand correctly how all of this works, a test that uses console login will be blind to this change because `getty(8)` invokes `login(1)` with full root privilege _anyway_, and `login(1)` doesn't do any internal privilege separation.  A test of remote login via SSH, however, should be able to determine whether the change is safe, because sshd _does_ do internal privilege separation and runs PAM modules from an unprivileged context (I can't point at code or documentation that says this, but the original reason I developed this patch is, I tripped over SSH doing it when experimenting with removing as many setuid-root programs as possible from a server I maintain).  I think I see how to write an automated test based on SSH doing this, and will attempt to do so (and add it to the PR) later today.
