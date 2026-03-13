From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Fri, 13 Mar 2026 16:18:31 +0000
Message-ID: <498801.c4056315057@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4056315057
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the second sudo would start before the first has finished authenticating, right? But I could see the journalctl output interfere with the second sudo. The fact that it worked when starting journalctl after systemd-run confirms FIDO does support doing two sudo's, so that's at least good. Perhaps we can make journalctl quieter, so it only starts producing output after systemd-run has actually started?
