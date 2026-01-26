From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/howdy: incompatible with polkit-127
Date: Mon, 26 Jan 2026 21:55:16 +0000
Message-ID: <483867.c3801942001@nixpkgs.nixlore.dev>
In-Reply-To: <483867@nixpkgs.nixlore.dev>
References: <483867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483867#issuecomment-3801942001
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `polkit-gnome-authentication-agent-1` and this doesn't seem to happen on my end.

Here's the service file
```ini
[Install]
After=graphical-session.target
WantedBy=graphical-session.target
Wants=graphical-session.target

[Service]
ExecStart=/nix/store/459ikvr6p8ws8wakk3izjdk7rgrvlfi0-polkit-gnome-0.105/libexec/polkit-gnome-authentication-agent-1
Restart=on-failure
RestartSec=1
TimeoutStopSec=10
Type=simple

[Unit]
Description=polkit-gnome-authentication-agent-1
```
I also don't remember setting any special configs for howdy to work. Perhaps try different auth agents or modify their service files as people describe in that issue.
