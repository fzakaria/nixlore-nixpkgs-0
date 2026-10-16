From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 16 Oct 2026 09:07:22 +0000
Message-ID: <535319.c6212066231@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-6212066231
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PrivateUsers rendered

what do you mean by that?

> /var/lib/crowdsec itself is still not in the new dirs list here, only data_dir below it)

every parent directory is also created. So `/var/lib/crowdsec` is indeed created (otherwise my system would fail as well?).

> every later start fails with user already exist because the guard only checks the file.

1. Every later start of _what_? `crowdsec`? `crowdsec-setup`?
2. How is that a problem, if we only check the file? The file can only exist, _if_ the machine has been added to the database. So the command wouldn't get executed if the file is there?
3. I can't reproduce the error either by restarting `crowdsec` or `crowdsec-setup`.

> --file alone doesn't fix the DB-first ordering. Checked v1.8.1 climachine/delete.go: no confirmation prompt, missing row returns nil, so this is a no-op on healthy boots.

so what's the problem then? I thought you said it would start with the fail `user already exists` but now you are saying it's a no-op on healthy boots? Am I missunderstanding something?

> Same deployment, for the PrivateUsers story: AmbientCapabilities = [ "CAP_DAC_READ_SEARCH" ] read nothing — caps held inside the userns don't apply to host inodes, the file acquisition globbed zero files with no hint why. Supplementary groups DO map through the userns (journal source reads fine via systemd-journal, and adding the crowdsec user to the log dir's owning group fixed those reads). So the extraGroups option here is the right shape; the capability route is a trap.

https://github.com/user-attachments/assets/59d8246a-2088-41f3-abbe-0565cd48d7e4

Nah but for real, what are you trying to tell me here? https://public-files.tornaxo7.de/emojis/kekw.png Why do you use `AmbientCapabilities` if you used `extraGroups` anyhow? What is the problem now in this module?
