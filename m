From: "escpod" <escpod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] citrix_workspace: 25.05 -> 25.08.10
Date: Wed, 24 Dec 2025 15:47:41 +0000
Message-ID: <464965.c3690132479@nixpkgs.nixlore.dev>
In-Reply-To: <464965@nixpkgs.nixlore.dev>
References: <464965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464965#issuecomment-3690132479
X-GitHub-Login: escpod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, it looks like i was applying the diff incorrectly 🤡 I'm now getting the same error as @khaneliman, with these logs: `$ journalctl -p 3 `
> 
> ```
> citrix-selfservice[1952971]: Failed to connect with logd.
> citrix-selfservice[1952971]: Failed to extract Base64 string from arguments
> citrix-wfica[1952979]: Failed to connect with logd.
> citrix-wfica[1952979]: Failed to connect with logd.
> citrix-selfservice[1952971]: Failed to connect with logd.
> systemd-coredump[1952998]: [🡕] Process 1952971 (.selfservice-wr) of user 1000 terminated abnormally without generating a coredump.
> ```

I see the same logs in working fedora install, so that looks to be normal (except the laste coredump line).

I got rid of the @khaneliman EGL warning message by adding "--set GDK_BACKEND x11" but still get stuck at blank screen.

Comparing to fedora, its supposed to pop up a new window for your org's authentication. This gets printed in the terminal:
```
** (PrimaryAuthManager:93742): WARNING **: 10:36:41.760: webkit_settings_set_enable_offline_web_application_cache is deprecated and does nothing.
Load of Auth page started..
Page is redirected
Page is redirected
Loading uri..
Load finished..
Load of Auth page started..
Loading uri..
Load finished..
Load of Auth page started..
Loading uri..
Load finished..
```
