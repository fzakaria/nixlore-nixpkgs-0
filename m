From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.etc.overlay: handle case where bind mount is a symlink
Date: Mon, 29 Sep 2025 03:42:44 +0000
Message-ID: <437424.c3344744384@nixpkgs.nixlore.dev>
In-Reply-To: <437424@nixpkgs.nixlore.dev>
References: <437424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437424#issuecomment-3344744384
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a read only `etc` setting you might still want to change the timezone.
This can be accomplished by creating a symlink to the desired timezone file and bind mounting that symlink over the `/etc/localtime` symlink, so that for systemd-timedated it looks like a regular symlink to the timezone file.
But when `etc` gets rebuilt, it needs to handle the bind mount to not mess things up.

This is the relevant context: https://github.com/nix-community/impermanence/issues/153
(sorry, should have linked that earlier)
