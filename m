From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{autoUpgrade,switchable-system}: introduce the concepts of switch inhibitors and reboot triggers
Date: Mon, 22 Dec 2025 12:53:40 +0000
Message-ID: <473282.c3681988649@nixpkgs.nixlore.dev>
In-Reply-To: <473282@nixpkgs.nixlore.dev>
References: <473282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473282#issuecomment-3681988649
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this change also fix the issue that occurs when switching desktop environments? Currently, switching environments stops the old login manager and closes the terminal where the rebuild-switch command is running. The user needs to run the switch command from the tty to fully complete the action.

It could, if we add the right derivations to the switch inhibitors to prevent switching the system when they change. The user will then see a message suggesting to do `nixos-rebuild boot` and a reboot instead.
