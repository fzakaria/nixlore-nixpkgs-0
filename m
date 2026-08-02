From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Sun, 02 Aug 2026 12:33:53 +0000
Message-ID: <538078.c5157891481@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-5157891481
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw I created two VM tests in https://github.com/NixOS/nixpkgs/pull/548403/changes that verify that the directories are properly set up, both in the bind-mount case and in the diverted `home` case.

I wonder if this problem boils down to `systemd-tmpfiles-resetup` not running properly on a switch, as indicated by you in

> I think, systemd-tmpfiles-resetup didn't even restart even if I delete every directory, and re-run nixos-rebuild switch. the systemd-tmpfiles-resetup unit will just not create the directories, and nextcloud-setup will complain and crash. Then that means this error is out of scope for nextcloud module (but nonetheless still needs to be solved so people can use nextcloud like they expect?)

Do you think you could create a minimal reproducer w/o Nextcloud to verify it's a tmpfiles-only issue to confirm? Would then poke the nixos/systemd maintainers.
