From: "i-like-noodles" <i-like-noodles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 20:29:56 +0000
Message-ID: <493934.c3969059677@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969059677
X-GitHub-Login: i-like-noodles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, maybe this could help. `ssh` works to log in, and running `/bin/sh` from there also works.

`machinectl shell vm1` gives the same output as OP

`journalctl --machine vm1`:

```
Feb 26 21:05:28 vm1 systemd[1]: Started Shell for User root.
Feb 26 21:05:28 vm1 (sh)[2314]: PAM unable to dlopen(/nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so): /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so: undefined symbol: pam_syslog
Feb 26 21:05:28 vm1 (sh)[2314]: PAM adding faulty module: /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so
Feb 26 21:05:28 vm1 (sh)[2314]: pam_unix(login:session): session opened for user root(uid=0) by root(uid=0)
Feb 26 21:05:28 vm1 systemd[1]: Starting User Runtime Directory /run/user/0...
Feb 26 21:05:28 vm1 systemd-logind[167]: New session 'c10' of user 'root' with class 'user-early' and type 'tty'.
Feb 26 21:05:28 vm1 systemd[1]: Finished User Runtime Directory /run/user/0.
Feb 26 21:05:28 vm1 systemd[1]: Starting User Manager for UID 0...
Feb 26 21:05:28 vm1 (systemd)[2318]: pam_unix(systemd-user:session): session opened for user root(uid=0) by (uid=0)
Feb 26 21:05:28 vm1 systemd-logind[167]: New session 'c11' of user 'root' with class 'manager-early' and type 'unspecified'.
Feb 26 21:05:28 vm1 systemd[2318]: Queued start job for default target Main User Target.
Feb 26 21:05:28 vm1 systemd[2318]: Created slice User Application Slice.
Feb 26 21:05:28 vm1 systemd[2318]: Started Daily Cleanup of User's Temporary Directories.
Feb 26 21:05:28 vm1 systemd[2318]: Reached target Paths.
Feb 26 21:05:28 vm1 systemd[2318]: Reached target Timers.
Feb 26 21:05:28 vm1 systemd[2318]: Starting D-Bus User Message Bus Socket...
Feb 26 21:05:28 vm1 systemd[2318]: PipeWire PulseAudio was skipped because of an unmet condition check (ConditionUser=!root).
Feb 26 21:05:28 vm1 systemd[2318]: PipeWire Multimedia System Sockets was skipped because of an unmet condition check (ConditionUser=!root).
Feb 26 21:05:28 vm1 systemd[2318]: Starting Create User Files and Directories...
Feb 26 21:05:28 vm1 systemd[2318]: Finished Create User Files and Directories.
Feb 26 21:05:28 vm1 systemd[2318]: Listening on D-Bus User Message Bus Socket.
Feb 26 21:05:28 vm1 systemd[2318]: Reached target Sockets.
Feb 26 21:05:28 vm1 systemd[2318]: Reached target Basic System.
Feb 26 21:05:28 vm1 systemd[2318]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
Feb 26 21:05:28 vm1 systemd[2318]: Reached target Main User Target.
Feb 26 21:05:28 vm1 systemd[2318]: Startup finished in 107ms.
Feb 26 21:05:28 vm1 systemd[1]: Started User Manager for UID 0.
Feb 26 21:05:28 vm1 systemd[1]: Started Session c10 of User root.
Feb 26 21:05:28 vm1 (sh)[2314]: PAM PAM failed: Module is unknown
Feb 26 21:05:28 vm1 (sh)[2314]: container-shell@1.service: Failed to set up PAM session: Operation not permitted
Feb 26 21:05:28 vm1 (sh)[2314]: container-shell@1.service: Failed at step PAM spawning /bin/sh: Operation not permitted
Feb 26 21:05:28 vm1 systemd[1]: container-shell@1.service: Deactivated successfully.
Feb 26 21:05:28 vm1 systemd[1]: container-shell@1.service: Consumed 30ms CPU time over 286ms wall clock time, 10.5M memory peak, 6.2M read from disk.
Feb 26 21:05:28 vm1 systemd[1]: session-c10.scope: Deactivated successfully.
Feb 26 21:05:28 vm1 systemd-logind[167]: Session c10 logged out. Waiting for processes to exit.
Feb 26 21:05:28 vm1 systemd-logind[167]: Removed session c10.
Feb 26 21:05:38 vm1 systemd[1]: Stopping User Manager for UID 0...
Feb 26 21:05:38 vm1 systemd[2318]: Activating special unit Exit the Session...
Feb 26 21:05:38 vm1 systemd[2318]: Stopped target Main User Target.
Feb 26 21:05:38 vm1 systemd[2318]: Stopped target Basic System.
Feb 26 21:05:38 vm1 systemd[2318]: Stopped target Paths.
Feb 26 21:05:38 vm1 systemd[2318]: Stopped target Sockets.
Feb 26 21:05:38 vm1 systemd[2318]: Stopped target Timers.
Feb 26 21:05:38 vm1 systemd[2318]: Stopped Daily Cleanup of User's Temporary Directories.
Feb 26 21:05:38 vm1 systemd[2318]: Closed D-Bus User Message Bus Socket.
Feb 26 21:05:38 vm1 systemd[2318]: Stopped Create User Files and Directories.
Feb 26 21:05:38 vm1 systemd[2318]: Removed slice User Application Slice.
Feb 26 21:05:38 vm1 systemd[2318]: Reached target Shutdown.
Feb 26 21:05:38 vm1 systemd[2318]: Finished Exit the Session.
Feb 26 21:05:38 vm1 systemd[2318]: Reached target Exit the Session.
Feb 26 21:05:38 vm1 systemd-logind[167]: Removed session c11.
Feb 26 21:05:38 vm1 (sd-pam)[2320]: pam_unix(systemd-user:session): session closed for user root
Feb 26 21:05:38 vm1 systemd[1]: user@0.service: Deactivated successfully.
Feb 26 21:05:38 vm1 systemd[1]: Stopped User Manager for UID 0.
Feb 26 21:05:38 vm1 systemd[1]: user@0.service: Consumed 92ms CPU time over 10.203s wall clock time, 18.3M memory peak, 9.3M read from disk.
Feb 26 21:05:38 vm1 systemd[1]: Stopping User Runtime Directory /run/user/0...
Feb 26 21:05:38 vm1 systemd[1]: run-user-0.mount: Deactivated successfully.
Feb 26 21:05:38 vm1 systemd[1]: user-runtime-dir@0.service: Deactivated successfully.
Feb 26 21:05:38 vm1 systemd[1]: Stopped User Runtime Directory /run/user/0.
```
