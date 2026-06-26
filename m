From: "ozone" <ozone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm: UID mismatch of gdm-greeter-* users due to update
Date: Fri, 26 Jun 2026 17:47:49 +0000
Message-ID: <525919.c4811988818@nixpkgs.nixlore.dev>
In-Reply-To: <525919@nixpkgs.nixlore.dev>
References: <525919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525919#issuecomment-4811988818
X-GitHub-Login: ozone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too started seeing the warning messages since updating to 26.05. `nixos-rebuild switch` occasionally caused the system to abruptly go to a black screen with a white underscore (I believe it's the same screen @vin-rossi mentioned). I got tired of this behavior so I decided to work around the problem.

I first checked that no files belonged to these users:
```
sudo find / -uid 60579 -or -uid 60580 -or -uid 60581 -or -uid 60582
```
This returned a couple of benign error messages (_Permission denied_ on certain mounted devices, and _No such file or directory_ for some files under `/proc/`) but more importantly it did not return any files, which confirmed my intuition that these users do not own anything on the file system.

I then manually edited `/etc/passwd`. I changed the UIDs of `grm-greeter-{2..4}` to match the newly expected values. While doing so I noticed that `gdm-greeter-4` and `gdm-greeter-5` shared the same UID (`60582`), which doesn't sound too good!

I changed the following lines in `/etc/passwd` (first and last line remain unchanged, I just listed them for context):
```
gdm-greeter:x:60578:...
gdm-greeter-2:x:60580:...
gdm-greeter-3:x:60581:...
gdm-greeter-4:x:60582:...
gdm-greeter-5:x:60582:...
```
to:
```
gdm-greeter:x:60578:...
gdm-greeter-2:x:60579:...
gdm-greeter-3:x:60580:...
gdm-greeter-4:x:60581:...
gdm-greeter-5:x:60582:...
```

I then rebooted to ensure no running process would cache the wrong UID. Restarting `display-manager.service` may suffice, but I wanted to play it as safe as possible.

@mattdale77: after the reboot, I can confirm that `/var/lib/nixos/uid-map` showed the new UIDs.

I believe this is a safe workaround, but I'm no `gdm` expert. Can someone more familiar with it confirm this is acceptable?
