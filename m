From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gcr-ssh-agent: fix env SSH_AUTH_SOCK
Date: Wed, 25 Nov 2026 06:17:15 +0000
Message-ID: <531473.c7154635160@nixpkgs.nixlore.dev>
In-Reply-To: <531473@nixpkgs.nixlore.dev>
References: <531473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531473#issuecomment-7154635160
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi, don't you get this dbus error when using this over ssh?
> 
> No, I don't get it
> 
> ```
> ❯ ssh localhost
> dpd-@PereBook Linux 6.18.57 x86_64 GNU/Linux NixOS 26.05 (Yarara)
> 
> 🌐❯ ssh 127.0.0.1
> Last login: Tue Nov 24 23:10:48 2026 from ::1
> dpd-@PereBook Linux 6.18.57 x86_64 GNU/Linux NixOS 26.05 (Yarara)
> 
> 🌐❯ journalctl --user -u gcr-ssh-agent.service -b
> Oct 19 20:57:06 PereBook systemd[2420]: Started GCR ssh-agent wrapper.
> ```
> 
> > I think it's a bit imprecise to say that SSH_AUTH_SOCK isn't set (ever) -- it gets set in the graphical environment, because it inherits the systemd user environment
> 
> I use i3, without a DE, and the variable was not set

Aha, so you're on a non-systemd managed DE, which explains why the env var is missing, but once you set it (like in this PR), it works, because you do have a display.

It's a bit annoying that gcr-ssh-agent doesn't work over ssh, but that's an upstream (GNOME) issue.
