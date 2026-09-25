From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Fri, 25 Sep 2026 17:16:37 +0000
Message-ID: <543621.c5836478364@nixpkgs.nixlore.dev>
In-Reply-To: <543621@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#issuecomment-5836478364
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> VM test passes without any changes. The output is fine. Maybe something with sudo? You do not need to run it with sudo as systemd-run does user/group switching for you.

I have the same problem without sudo, am I holding it wrong?


```
❯ navidrome-cli --help
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to start transient unit 'navidrome-admin.service'.
Authenticating as: Chris Moultrie (tebriel)
Password:
==== AUTHENTICATION COMPLETE ====

tebriel in 🌐 bard in ~ took 5s
❯
```
--edit--

turning off --quiet I see the exit code error 👀 

--edit2--

I don't get the helptext until I specify `-P WorkingDirectory=/var/lib/navidrome/ \`

--edit3--

I don't see the actual help text though I see all the other logs

```
machine # [   10.691189] dhcpcd[1132]: eth0: probing address 10.0.2.15/24
machine # [   10.692657] navidrome[1134]: time="2026-09-25T17:28:04Z" level=info msg="----> Navidrome server is ready!" address="127.0.0.1:4533" startupTime=915.1ms tlsEnabled=false
machine # Connection to localhost (127.0.0.1) 4533 port [tcp/*] succeeded!
machine: (finished: waiting for TCP port 4533 on localhost, in 0.08 seconds)
machine: must succeed: navidrome-cli --help
machine # [   10.795486] systemd[1]: Starting [systemd-run] /nix/store/isp7p0s21ard3651di27bwjkqc567n21-navidrome-0.61.2/bin/navidrome --configfile /nix/store/6x5g3zfkshnfqm9pyjkkwvmhr7lbv898
-navidrome.json --help...
machine # [   10.826700] systemd[1]: Started [systemd-run] /nix/store/isp7p0s21ard3651di27bwjkqc567n21-navidrome-0.61.2/bin/navidrome --configfile /nix/store/6x5g3zfkshnfqm9pyjkkwvmhr7lbv898-
navidrome.json --help.
machine # [   10.867742] systemd[1]: navidrome-admin.service: Deactivated successfully.
machine: (finished: must succeed: navidrome-cli --help, in 0.12 seconds)
```

--edit4--

it's suppressed in the test output but is present

investigating why it works in the VM and not on my host

--edit5--

CHDIR for the unit is forbidden for some reason unless I specify the WorkingDirectory

```
Sep 25 13:34:56 bard (navidrome)[1620499]: navidrome-admin.service: Changing to the requested working directory failed: Permission denied
Sep 25 13:34:56 bard (navidrome)[1620499]: navidrome-admin.service: Failed at step CHDIR spawning /nix/store/wkpbwfigmw32m3j3w7dpl48xxj2h9a8n-navidrome-0.64.2/bin/navidrome: Permission denied
```

--edit6--

`--same-dir` is "inherit root directory from caller".
when no `WorkingDirectory` is set (in the case of this admin wrapper) it defaults to the root dir

> If not set, defaults to the root directory when systemd is running as a system instance and the respective user's home directory if run as user.

If I `cd` to `/var/lib/navidrome` (the `WorkingDirectory` on the navidrome unit) the wrapper works.

--conclusion--

@RossSmyth I think we should set `WorkingDirectory` in the unit as the `navidrome` user might not have access to the `same-dir` as the running user.
