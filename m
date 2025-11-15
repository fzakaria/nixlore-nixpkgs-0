From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All user passwords removed after update
Date: Sat, 15 Nov 2025 20:12:07 +0000
Message-ID: <462033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462033
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I am not even sure what caused this or even how to report it, but, after updating today, I was locked out of my system: passwords didn't work.

The timeline of events went as follows:
1. Boot into my desktop and log in as user in the display manager and root in a separate TTY. Everything is normal.
2. Attempt to update.
3. Run nix-collect-garbage because disk is full.
4. Continue updating.
5. Some time later, while in my desktop environment, I get Hyprland warnings #461697 (meaning the update has completed)
6. Computer suddenly powers off; not the first time it happens after an update
7. Reboot
8. Can't log into my user. Password doesn't match
9. Can't log into root. Password doesn't match
10. Reboot into older generation. Passwords still don't work

My system's passwords are not managed by NixOS, so it shouldn't even be touching the /etc/shadow file. In the end, I had to boot into a rescue pen drive I had to run passwd on my accounts. Either way, I am currently posting this from an older generation due to the aforementioned #461697 bug.

I know it *could* be that the sudden poweroff after the update corrupted /etc/shadow, but I'd rather document this to see if it has happened to anyone else, and if it has, find out why.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462033
