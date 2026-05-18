From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse2: drop
Date: Mon, 18 May 2026 22:15:59 +0000
Message-ID: <521536.c4482715004@nixpkgs.nixlore.dev>
In-Reply-To: <521536@nixpkgs.nixlore.dev>
References: <521536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521536#issuecomment-4482715004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before we can drop it we need to either migrate all its dependents, break functionality or disable it in users or remove those packages. fuse3 needs explicit support in programs as the include path for the main header changed and return values for functions are different, so just mass upgrading it might result in broken packages or worse that silently features are deactivated.

I start with the users on my machine:
- rclone https://github.com/NixOS/nixpkgs/pull/521729
- exfat https://github.com/NixOS/nixpkgs/pull/521739
- ntfs3g sadly has no support for fuse3 https://github.com/tuxera/ntfs-3g/issues/54
	- I use it through udisks which also can use the ntfs kernel module, so we maybe can just drop it there?
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/base.nix#L30
	- Not sure how to migrate this safely, probably needs a big breaking change warning in the release notes
