From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Auto rotate screen does not work
Date: Sat, 09 May 2026 22:31:07 +0000
Message-ID: <518448.c4413856846@nixpkgs.nixlore.dev>
In-Reply-To: <518448@nixpkgs.nixlore.dev>
References: <518448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518448#issuecomment-4413856846
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this seems to be the problem the session scope of logind and kwin is different. I don't know what causes this or how to fix it tho.

```
➜ cat /proc/$(pgrep kwin_wayland | head -1)/cgroup
0::/user.slice/user-1000.slice/user@1000.service/session.slice/plasma-kwin_wayland.service
~
➜ cat /proc/$(loginctl session-status 2 | grep "Leader:" | awk '{print $2}')/cgroup
0::/user.slice/user-1000.slice/session-2.scope

```
