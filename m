From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: 7.5.1 -> 7.6.0
Date: Fri, 30 Oct 2026 02:05:27 +0000
Message-ID: <580773.c6513162911@nixpkgs.nixlore.dev>
In-Reply-To: <580773@nixpkgs.nixlore.dev>
References: <580773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580773#issuecomment-6513162911
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into a test failure with this. Too tired to look into this now:
```
server: must succeed: systemctl --no-pager -l status apparmor.service
server: (finished: must succeed: systemctl --no-pager -l status apparmor.service, in 0.02 seconds)
server: waiting for unit apparmor.service
server: (finished: waiting for unit apparmor.service, in 0.02 seconds)
(finished: subtest: Verify AppArmor service is started without issue, in 0.51 seconds)
subtest: incus-user allows restricted access for users
server: must fail: incus project show user-1000
server # Error: Project not found
server: (finished: must fail: incus project show user-1000, in 0.02 seconds)
server: must succeed: su - testuser bash -c 'incus list'
server # [   28.780079] su[1858]: Successful su for testuser by root
server # [   28.788531] su[1858]: pam_unix(su:session): session opened for user testuser(uid=1000) by (uid=0)
server # [   28.809641] systemd[1]: Started Incus Container and Virtual Machine Management User Daemon.
server # [   28.920277] incus-user[1866]: time="2026-10-30T02:01:30Z" level=info msg="Setting up for uid 1000"
server # [   28.922044] incus-user[1866]: time="2026-10-30T02:01:30Z" level=info msg="Setting up for uid 1000"
server # [   28.971604] incus-user[1866]: time="2026-10-30T02:01:30Z" level=error msg="Failed to setup new user: Unable to create project: Failed creating project \"user-1000\": Failed adding database record: This \"Project\" entry already exists"
server # If this is your first time running Incus on this machine, you should also run: incus admin init
server # To start your first container, try: incus launch images:ubuntu/24.04
server # Or for a virtual machine: incus launch images:ubuntu/24.04 --vm
server # 
server # [   28.981380] incus-user[1866]: time="2026-10-30T02:01:30Z" level=info msg="Setting up for uid 1000"
server # [   28.984608] incus-user[1866]: time="2026-10-30T02:01:30Z" level=info msg="Setting up for uid 1000"
server # Error: Get "http://unix.socket/1.0?project=user-1000": read unix @->/var/lib/incus/unix.socket.user: read: connection reset by peer
server # [   29.009096] incus-user[1866]: time="2026-10-30T02:01:30Z" level=error msg="Failed to setup new user: Unable to create project: Failed creating project \"user-1000\": Failed adding database record: This \"Project\" entry already exists"
server: output: Usage: incus list ([<remote>:]|--all-remotes) [<filter>...]
                  ┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅┅


!!! Test "incus-user allows restricted access for users" failed with error: "command `su - testuser bash -c 'incus list'` failed (exit code 1)"
server # [   29.016822] incus-user[1866]: time="2026-10-30T02:01:30Z" level=error msg="Failed to setup new user: Unable to create project: Failed creating project \"user-1000\": Failed adding database record: This \"Project\" entry already exists"
!!! Traceback (most recent call last):
!!!   File "<string>", line 143, in <module>
!!!     server.succeed("su - testuser bash -c 'incus list'")
!!! 
!!! RequestedAssertionFailed: command `su - testuser bash -c 'incus list'` failed (exit code 1)
cleanup
kill QemuMachine (pid 45)
```
Feel free to pick this up, otherwise i'll do that eventually.
