From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Tue, 23 Dec 2025 22:07:24 +0000
Message-ID: <471330.c3688090511@nixpkgs.nixlore.dev>
In-Reply-To: <471330@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#issuecomment-3688090511
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly I keep getting this:
```
subtest: socket activation on a non-standard port
client: must succeed: cat /nix/store/96x7i2w9xrkr767yjs8r8qbc62r3z9rw-privkey.snakeoil > privkey.snakeoil
server-lazy # [   23.055598] sshd-session[935]: Disconnected from user root 2001:db8:1::1 port 48236
server-lazy # [   23.057921] sshd-session[930]: pam_unix(sshd:session): session closed for user root
server-lazy # [   23.066072] systemd[1]: sshd@1-2-2001:db8:1::5:22-2001:db8:1::1:48236.service: Deactivated successfully.
server-lazy # [   23.071242] systemd[1]: session-3.scope: Deactivated successfully.
server-lazy # [   23.076179] systemd-logind[663]: Session 3 logged out. Waiting for processes to exit.
server-lazy # [   23.079280] systemd-logind[663]: Removed session 3.
client: (finished: must succeed: cat /nix/store/96x7i2w9xrkr767yjs8r8qbc62r3z9rw-privkey.snakeoil > privkey.snakeoil, in 0.02 seconds)
client: must succeed: chmod 600 privkey.snakeoil
client: (finished: must succeed: chmod 600 privkey.snakeoil, in 0.02 seconds)
client: must succeed: ssh -p 2222 -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@192.168.2.5 true
client # ssh: connect to host 192.168.2.5 port 2222: No route to host
client: output: 
!!! Test "socket activation on a non-standard port" failed with error: "command `ssh -p 2222 -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@192.168.2.5 true` failed (exit code >
!!! Traceback (most recent call last):
!!!   File "<string>", line 61, in <module>
!!!     client.succeed(
!!! 
!!! RequestedAssertionFailed: command `ssh -p 2222 -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil root@192.168.2.5 true` failed (exit code 255)
cleanup
```
