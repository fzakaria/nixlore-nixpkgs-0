From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 12 Feb 2026 21:56:55 +0000
Message-ID: <446307.c3893613022@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3893613022
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for trying out the changes and reporting any issues :)

> Error: cscli hubtest list: unable to load hubtest: while creating data dir: mkdir /.cache: read-only file system

That's really weird. Why does it want to write to `/.cache`? Hm... I assume that it uses an environment variable which is somehow set to `/` per default.

> Error: cscli setup: open /var/lib/crowdsec/data/detect.yaml: no such file or directory

This should be fixeable by just creating the file.

> but it asks for the sudo password on each tab press, and displays every completion in duplicate... Which isn't ideal.

Hm... one idea would be to introduce an option where you can set a group name which will then be used in the sudoers-file to disable passwords for all users which are in this group to invoke the `cscli` without asking for a password. https://emojis.tornaxo7.de/thonk.png but I'm unsure about this approach
