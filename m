From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Tue, 02 Jun 2026 20:11:23 +0000
Message-ID: <509954.c4606625917@nixpkgs.nixlore.dev>
In-Reply-To: <509954@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#issuecomment-4606625917
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it seems the only thing left to discuss is should the Nix service file differ from the upstream one (Type, UMask, WorkingDirectory).

I'm on board with changing `Type` from `simple` to `exec` like @connor-grady suggested. I've overlooked this a lot myself but after reading up on it again, more often than not I believe `Type=exec` is the way to go. This is the pertinent information from [`systemd.services(5)`](https://man.archlinux.org/man/systemd.service.5)

> •The exec type is similar to simple, but the service manager will consider the unit started immediately after the main service binary has been executed. The service manager will delay starting of follow-up units until that point. (Or in other words: simple proceeds with further jobs right after fork() returns, while exec will not proceed before both fork() and execve() in the service process succeeded.) Note that this means systemctl start command lines for exec services will report failure when the service's binary cannot be invoked successfully (for example because the selected User= does not exist, or the service binary is missing). This type is implied if credentials are used (refer to LoadCredential= in [systemd.exec(5)](https://man.archlinux.org/man/systemd.exec.5.en) for details).

Let's say someone opts to create a different user for this service to use, rather than the default `unpackerr`. If they don't declare `users.users.someUser`, and the systemd service is set to `Type=simple`, it will fork `/path/to/store/bin/unpackerr --config someFile`, and then the service proceeds. What if they aren't using the default `unpackerr` user, but also forget to declare the user they're running this under?

To my understanding:
- `Type=simple` will consider the unit started (since we're only forking the process), and then realize it doesn't have what is necessary to continue, report it as failed, and then either stop or restart.
- `Type=exec` will fail altogether, since the `execve()` call catches the user not existing (or any other errors), without ever trying to proceed, barring restarts if that has been set

---

I also agree with dropping `WorkingDirectory`. Unpackerr doesn't require that, and after second thought, our systemd service here isn't even accessing anything in `/tmp` to my knowledge.

---

Lastly, I think dropping `UMask` would be best as well. I thought about it some more, and as @connor-grady said, it's redundant in the sense that the `file_mode` and `dir_mode` settings for Unpackerr will just overwrite it.

If someone *really* wants the UMask setting set to something other than the default `0022`, then they could just edit `systemd.services.unpackerr.serviceConfig.UMask`

~~I only see this happening if someone wanted to run unpackerr under a different group (e.g. I run mine under a central `downloads` group which my main user is in), and they *don't* end up setting `file_mode` and `dir_mode`.~~
I was mistaken here - `file_mode` and `dir_mode` have defaults - even in this scenario it doesn't make sense to set `UMask`.
