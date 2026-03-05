From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Thu, 05 Mar 2026 04:14:32 +0000
Message-ID: <488429.c4002045402@nixpkgs.nixlore.dev>
In-Reply-To: <488429@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#issuecomment-4002045402
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the PR *does* introduce a compatibility mechanism; the `powerUpCommands` option still works, just with a warning that it's deprecated. How else is deprecation supposed to work?

> There was no requirement on a technical level to simultaneously deprecate it.

I just don't see a reason for this particular option to exist. If it didn't exist before and it were proposed today, it would be rejected. IMO that's grounds for deprecation. Abstractions like this one represent maintenance overhead (see: this reason this PR exists), so they have to be justified by the value they add. And `powerUpCommands` is just not pulling very much weight.
