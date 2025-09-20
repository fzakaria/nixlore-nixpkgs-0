From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: wait for `NameOwnerChanged` after systemd `Reexecute`
Date: Sat, 20 Sep 2025 09:26:15 +0000
Message-ID: <442756.c3314841954@nixpkgs.nixlore.dev>
In-Reply-To: <442756@nixpkgs.nixlore.dev>
References: <442756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442756#issuecomment-3314841954
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the error happens when systemd takes too much time to re-execute.

We hit the the error because we had a lot of (bind-)mounts and whenever systemd re-executes, it serializes all of its state in order to pass it to the new systemd process and that serialization is linear in terms of the number of the mounts. So if you have a lot of mounts, it can take a long time to re-execute. For example, if I create 10000 bind-mounts on my system with these commands:
```sh
mkdir -p -- dest $(seq 0 9999)
for (( i = 0; i < 9999; i++ )); do
  mount --bind dest $i
done
```
Warning : on my laptop this also made polkit not work anymore which locked me out of run0.

Then systemd takes 20 seconds to reexecute. This can be timed with `time systemctl --user daemon-rexec`.

With that many mounts, we get this error:
```
reloading user units for user...
Error: Failed to restart nixos-activation.service

Caused by:
    Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
```
With this patch, the error goes away and instead switch-to-configuration waits until systemd is done (so it would take 20 seconds in this case).
