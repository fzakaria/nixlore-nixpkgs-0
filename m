From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Sun, 06 Dec 2026 20:44:26 +0000
Message-ID: <597629.c7464616218@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7464616218
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this will help

You are right.

Today i finally switched from Pantheon Desktop to GNOME. I have run `nixos-rebuild `inside `tmux` (with -d), but the session was still killed when the desktop was shut down. Interestingly the new desktops login was shown. Perfect transition. It also looked like no action was missing from the rebuild when running it a second time. I can try `screen` next time, but it's probably the same.

I don't understand why a command running as root like tmux is killed when the desktop is stopped.

Maybe nixos-rebuild could just tell a background service to do the switch without relying on a user session? But maybe that is already how it works (nixos-rebuild-switch-to-configuration.service)?

```
[root@gaming:~]# time nixos-rebuild switch
building the system configuration...
Starting [systemd-run] /nix/store/r5b5kcyb3lpaw0f5qhylgm4xzkffzspv-nixos-system-gaming-26.11.937.dd3cfcafd316/bin/switch-to-configuration switch...
Started [systemd-run] /nix/store/r5b5kcyb3lpaw0f5qhylgm4xzkffzspv-nixos-system-gaming-26.11.937.dd3cfcafd316/bin/switch-to-configuration switch.
Checking switch inhibitors... done
updating GRUB 2 menu...
switching to system configuration /nix/store/r5b5kcyb3lpaw0f5qhylgm4xzkffzspv-nixos-system-gaming-26.11.937.dd3cfcafd316
activating the configuration...
[agenix] creating new generation in /run/agenix.d/4
[agenix] decrypting secrets...
decrypting '/nix/store/***-restic-password.age' to '/run/agenix.d/4/restic-password'...
decrypting '/nix/store/***-restic-rest.age' to '/run/agenix.d/4/restic-rest'...
[agenix] symlinking new secrets to /run/agenix (generation 4)...
[agenix] removing old secrets (generation 3)...
[agenix] chowning...
setting up /etc...
reloading user units for davidak...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
finished switching to system configuration /nix/store/r5b5kcyb3lpaw0f5qhylgm4xzkffzspv-nixos-system-gaming-26.11.937.dd3cfcafd316
nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Done. The new configuration is /nix/store/r5b5kcyb3lpaw0f5qhylgm4xzkffzspv-nixos-system-gaming-26.11.937.dd3cfcafd316
```
