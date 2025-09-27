From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "sssd: 2.9.7 -> 2.11.1"
Date: Sat, 27 Sep 2025 09:12:48 +0000
Message-ID: <446576.c3341434578@nixpkgs.nixlore.dev>
In-Reply-To: <446576@nixpkgs.nixlore.dev>
References: <446576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446576#issuecomment-3341434578
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please wait before merge : 

`nixosTests.sssd` OK

```
machine: (finished: waiting for unit multi-user.target, in 14.09 seconds)
machine: waiting for unit sssd.service
machine: (finished: waiting for unit sssd.service, in 0.03 seconds)
machine: must succeed: sssctl config-check
machine: (finished: must succeed: sssctl config-check, in 0.04 seconds)
(finished: run the VM test script, in 14.22 seconds)
test script finished in 14.27s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
/nix/store/v3fy5rygsbsw4ics7j2issh4f9z6ihv6-vm-test-run-sssd
``` 
nixosTests.sssd-ldap OK
```
machine: (finished: waiting for passwd: password updated successfully to appear on tty 1, in 1.05 seconds)
(finished: subtest: Change alice's password, in 4.49 seconds)
subtest: Log in as alice with new password in virtual console 2
machine: sending key 'alt-f2'
machine: (finished: sending key 'alt-f2', in 0.01 seconds)
machine: waiting for success: [ $(fgconsole) = 2 ]
machine # [   19.311671] systemd[1]: Started Getty on tty2.
machine: (finished: waiting for success: [ $(fgconsole) = 2 ], in 0.23 seconds)
machine: waiting for unit getty@tty2.service
machine: (finished: waiting for unit getty@tty2.service, in 0.09 seconds)
machine: waiting for success: pgrep -f 'agetty.*tty2'
machine: (finished: waiting for success: pgrep -f 'agetty.*tty2', in 0.02 seconds)
machine: waiting for login:  to appear on tty 2
machine: (finished: waiting for login:  to appear on tty 2, in 0.02 seconds)
machine: sending keys 'alice\n'
machine: (finished: sending keys 'alice\n', in 0.06 seconds)
machine: waiting for login: alice to appear on tty 2
machine: (finished: waiting for login: alice to appear on tty 2, in 0.03 seconds)
machine: waiting for success: pgrep login
machine: (finished: waiting for success: pgrep login, in 0.03 seconds)
machine: waiting for Password:  to appear on tty 2
machine: (finished: waiting for Password:  to appear on tty 2, in 0.02 seconds)
machine: sending keys 'barfoo\n'
machine: (finished: sending keys 'barfoo\n', in 0.07 seconds)
machine: waiting for success: pgrep -u alice bash
machine: (finished: waiting for success: pgrep -u alice bash, in 0.03 seconds)
machine: sending keys 'touch done2\n'
machine # [   19.828184] login[1113]: pam_unix(login:auth): authentication failure; logname=LOGIN uid=0 euid=0 tty=/dev/tty2 ruser= rhost=  user=alice
machine # [   19.831685] slapd[954]: conn=1005 fd=15 ACCEPT from IP=127.0.0.1:52904 (IP=0.0.0.0:636)
machine # [   19.835145] slapd[954]: conn=1005 fd=15 TLS established tls_ssf=256 ssf=256 tls_proto=TLSv1.3 tls_cipher=TLS_AES_256_GCM_SHA384
machine # [   19.837665] slapd[954]: conn=1005 op=0 SRCH base="" scope=0 deref=0 filter="(objectClass=*)"
machine # [   19.839368] slapd[954]: conn=1005 op=0 SRCH attr=* altServer namingContexts supportedControl supportedExtension supportedFeatures supportedLDAPVersion supportedSASLMechanisms domainControllerFunctionality defaultNamingContext lastUSN highestCommittedUSN
machine # [   19.843278] slapd[954]: conn=1005 op=0 SEARCH RESULT tag=101 err=0 qtime=0.000019 etime=0.000166 nentries=1 text=
machine # [   19.846534] slapd[954]: conn=1005 op=1 BIND dn="uid=alice,ou=accounts,ou=posix,dc=example,dc=org" method=128
machine # [   19.848657] slapd[954]: conn=1005 op=1 BIND dn="uid=alice,ou=accounts,ou=posix,dc=example,dc=org" mech=SIMPLE bind_ssf=0 ssf=256
machine # [   19.851175] slapd[954]: conn=1005 op=1 RESULT tag=97 err=0 qtime=0.000019 etime=0.000706 text=
machine # [   19.853141] login[1113]: pam_sss(login:auth): authentication success; logname=LOGIN uid=0 euid=0 tty=/dev/tty2 ruser= rhost= user=alice
machine # [   19.855599] slapd[954]: conn=1005 op=2 UNBIND
machine # [   19.857161] slapd[954]: conn=1005 fd=15 closed
machine # [   19.863275] login[1113]: pam_unix(login:session): session opened for user alice(uid=1234) by LOGIN(uid=0)
machine # [   19.879490] systemd-logind[962]: New session 3 of user alice.
machine # [   19.882193] systemd[1]: Started Session 3 of User alice.
machine: (finished: sending keys 'touch done2\n', in 0.12 seconds)
machine: waiting for file '/home/alice/done2'
machine: (finished: waiting for file '/home/alice/done2', in 1.03 seconds)
(finished: subtest: Log in as alice with new password in virtual console 2, in 1.77 seconds)
(finished: run the VM test script, in 21.57 seconds)
test script finished in 21.63s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
/nix/store/mvglff91jvn3j0mvd4mp8zaicm56nljx-vm-test-run-sssd-ldap
```

Ok so have fix issue.
