From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gerrit: Enable PrivateMounts hardening in service config
Date: Sun, 05 Oct 2025 13:17:14 +0000
Message-ID: <448492.c3369052899@nixpkgs.nixlore.dev>
In-Reply-To: <448492@nixpkgs.nixlore.dev>
References: <448492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448492#issuecomment-3369052899
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a PR mentioning the various hardening options. At least the private mount one might have the potential to break things if another storage location is used, no?

It shouldn't. Mount points created or removed on the host are propagated to the process, but any actions done by the unit aren't propagated to the host.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#PrivateMounts=
