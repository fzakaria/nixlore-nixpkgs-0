From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/tasks/auto-upgrade.nix: inadequate shell quoting for --flake argument
Date: Tue, 28 Apr 2026 00:41:10 +0000
Message-ID: <449213.c4331496444@nixpkgs.nixlore.dev>
In-Reply-To: <449213@nixpkgs.nixlore.dev>
References: <449213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449213#issuecomment-4331496444
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug still exists in latest trunk.  Both sides of this conditional...

https://github.com/NixOS/nixpkgs/blob/75748ff7f591a934affe5f30993555fa68ea8b61/nixos/modules/tasks/auto-upgrade.nix#L217-L229

... need to be changed to properly shell-quote the command line they're constructing. I did not check the entire file; I would not be surprised if there are other places where shell quoting is also missing.
