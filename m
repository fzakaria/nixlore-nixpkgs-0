From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Fri, 24 Apr 2026 18:05:51 +0000
Message-ID: <501286.c4315291293@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4315291293
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the gdm issue, I asked around for some ideas in the GNOME Matrix channel and it's possible the issue has nothing to do with userdb - GNOME 50 changed gdm to look for the greeter session in a specific location. It's possible gdm can't finds it and falls back to the normal GNOME session.

To quote Adrian Vovk:

> gnome-session picks up the fact that it should run the `gnome-login` gnome-session session instead of the `gnome` gnome-session session by the fact that GDM has a dconf override
So in other words: GDM just launches a normal `gnome-session` and relies on dconf to tell the `gnome-session` binary to do the equivalent of `gnome-session --session gnome-login`, which then would launch a gnome session and _ultimately_ `org.gnome.Shell@gdm.service`
I'm guessing you don't have the dconf override functioning on Nix OS? Previously the only thing you'd notice missing is hardening. Like you could press the "calculator" button on a keyboard and it would launch a calculator behind the scenes. But GDM's login screen is hard-coded to suppress floating windows so you wouldn't see it anyway
But now since we're relying on dconf to work here, you're noticing that it's not working
Without the dconf override, `gnome-session` launches in normal mode, which launches `org.gnome.Shell@user.service`, and you get a normal user session instead of the greeter you were expecting
