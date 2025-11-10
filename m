From: "jimklimov" <jimklimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Mon, 10 Nov 2025 20:48:41 +0000
Message-ID: <460445.c3513837927@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3513837927
X-GitHub-Login: jimklimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on the purely NUT side, the run-time user (and in some cases group) for the daemons can be set with configuration files or CLI options. Generated `udev.rules` and similar files may be in more trouble to get adjusted for a custom deployment.

Note that currently (as tracked in https://github.com/networkupstools/nut/issues/3120), if NUT daemons do `setuid()` (when they start as `root` and are not configured to keep running as `root`), they implicitly `setgid()` to the primary account of that UID. The configured group name is only explicitly used to `chown` the pipe/socket files for NUT drivers and data server to talk to each other (so they may run as dedicated different UIDs and only share a non-default group to exchange data safely).
