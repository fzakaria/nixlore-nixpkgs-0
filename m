From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pihole: 6.1.4 -> 6.4
Date: Fri, 20 Mar 2026 10:35:58 +0000
Message-ID: <498231.rc2965041590@nixpkgs.nixlore.dev>
In-Reply-To: <498231.rc2959656295@nixpkgs.nixlore.dev>
References: <498231@nixpkgs.nixlore.dev> <498231.rc2959656295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498231#discussion_r2965041590
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/0001-Remove-sudo.patch b/pkgs/by-name/pi/pihole/0001-Remove-sudo.patch
> @@ -1,32 +1,20 @@
> [...]
> -Date: Sat, 6 Sep 2025 17:51:48 +0100
> -Subject: [PATCH 1/2] Remove sudo
> -
> -Rely on polkit and sensible permissions
> ----
> - pihole | 8 --------
> - 1 file changed, 8 deletions(-)
> -

My workflow for this kind of sucks because it's manual but from memory it goes something like:

- `nix develop .#pihole.unresholved`
- `cd /tmp && unpackPhase && cd source && git add . && git commit -am "Initial commit"` to make a baseline repo from which to patch
- `git apply` the patches
- `git commit --amend` or rebase to update patches
- export them again with `git format-patch HEAD~4`, where the number is the number of patches
- copy the .patch files back to the nixpkgs repo
