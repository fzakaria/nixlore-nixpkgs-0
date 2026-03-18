From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 15:08:27 +0000
Message-ID: <500971.rc2954136177@nixpkgs.nixlore.dev>
In-Reply-To: <500971.rc2953191323@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.rc2953191323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2954136177
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py b/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py
> @@ -51,13 +61,22 @@ class Pattern(TypedDict):
>  
>  def symlink_parents(p: Path) -> List[Path]:

> `p.parent` or `../`

Yeah no, never meant that and I see how this is misleading. No longer relevant, but to clear the confusion, the logic was that...

...a symlink at `a` resolving into `b` could be seen as an edge `a->b`, and it's customary to call one side a "parent" and the other a "child", and sometimes, e.g. working with dependency graphs where `->` often means "depends on", you might actually choose that the "parent" here is the target `b`
