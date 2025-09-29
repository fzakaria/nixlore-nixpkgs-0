From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.etc.overlay: handle case where bind mount is a symlink
Date: Mon, 29 Sep 2025 19:29:51 +0000
Message-ID: <437424.c3348725268@nixpkgs.nixlore.dev>
In-Reply-To: <437424@nixpkgs.nixlore.dev>
References: <437424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437424#issuecomment-3348725268
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This can be accomplished by creating a symlink to the desired timezone file and bind mounting that symlink over the /etc/
> 
> But then you would want to mount the timezone file with the mount option you provided, not the entire /etc, right?

Yes, this pr just uses the mount option on submounts of etc to preserve them, even when they are symlinks.
The bind mount for the timezone file is just over `/etc/localtime`
